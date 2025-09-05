From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] angle: mirror libglvnd library names
Date: Fri, 05 Sep 2025 12:06:26 +0000
Message-ID: <440054.rc2324917348@nixpkgs.nixlore.dev>
In-Reply-To: <440054.patch.a355fa78f3ad@nixpkgs.nixlore.dev>
References: <440054@nixpkgs.nixlore.dev> <440054.patch.a355fa78f3ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440054#discussion_r2324917348
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/angle/package.nix b/pkgs/by-name/an/angle/package.nix
> @@ -131,9 +134,25 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>        *${stdenv.hostPlatform.extensions.sharedLibrary}* \
>        -t "$out/lib"
> +
> +    symlink "libEGL.${shlExt}.1.1.0" "libEGL" "1"
> +    symlink "libEGL_vulkan_secondaries.${shlExt}.1.1.0" "libEGL_vulkan_secondaries" "1"
> +    symlink "libGLESv2.${shlExt}.2.1.0" "libGLESv2" "2"
> +    symlink "libGLESv2_vulkan_secondaries.${shlExt}.2.1.0" "libGLESv2_vulkan_secondaries" "2"
> +    symlink "libGLESv2_with_capture.${shlExt}.2.1.0" "libGLESv2_with_capture" "2"

```nix
let
  shlExt = toString (builtins.splitVersion stdenv.hostPlatform.extensions.sharedLibrary);
  symlinkLib = lib: ''
    ln -s "$out/lib/${lib.name}.${shlExt}.${lib.version}" "$out/lib/${lib.name}.${shlExt}.${lib.versions.major lib.version}"
    ln -s "$out/lib/${lib.name}.${shlExt}.${lib.version}" "$out/lib/${lib.name}.${shlExt}"
  '';
  libs = {
    "libEGL" = "1.1.0";
    "libEGL_vulkan_secondaries" = "1.1.0";
    "libGLESv2" = "2.1.0";
    "libGLESv2_vulkan_secondaries" = "2.1.0";
    "libGLESv2_with_capture" = "2.1.0";
  };
in
''
  ${map symlinkLib (lib.mapAttrsToList (name: value: { inherit name; version = value }) libs)}
'';
```

no idea of this nix works, just a rough draft.
The original feels like we're writing a lot across nix and bash and personally I find it hard to read.

Either I'd want the bash function to do more, e.g. you provide just `symlink "libEGL.${shlExt}.1.1.0"` and it identifies base name, splits out major ver, etc. Not provided as args.
Or I'd want more available in nix & just template out the few `ln` commands.

For this example it could be adjusted so all the `libEGL*` and `libGLESv2*` share one var for version.
Or the `libs` attrset could have a child called `variants` e.g. `variants = [ "vulkan_secondaries" "with_capture"` but at that point the templating nix might be a bit complex.

Also having the version defined within nix means we can update this part and the `gnFlags` part in one go.
