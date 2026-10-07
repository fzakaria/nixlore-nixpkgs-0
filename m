From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vlc4: init at 3.0.24-unstable-2026-10-07
Date: Wed, 07 Oct 2026 18:11:10 +0000
Message-ID: <558714.rc4210333864@nixpkgs.nixlore.dev>
In-Reply-To: <558714.patch.f197dd824fd0@nixpkgs.nixlore.dev>
References: <558714@nixpkgs.nixlore.dev> <558714.patch.f197dd824fd0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558714#discussion_r4210333864
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vl/vlc4/package.nix b/pkgs/by-name/vl/vlc4/package.nix
> @@ -0,0 +1,557 @@
> [...]
> +      set -eu -o pipefail
> +      nixpkgs=$(git rev-parse --show-toplevel)
> +      package="$nixpkgs/pkgs/by-name/vl/vlc4/package.nix"
> +      ${lib.getExe nix-update} "$UPDATE_NIX_ATTR_PATH" \
> +        --file "$nixpkgs" \
> +        --override-filename "$package" \
> +        --version=branch
> +    '';

suggestion (non-blocking): `nix-update-script` already covers this, same as `vlc`:

```diff
--- a/pkgs/by-name/vl/vlc4/package.nix
+++ b/pkgs/by-name/vl/vlc4/package.nix
@@ -82,3 +82,3 @@
   ncurses,
-  nix-update,
+  nix-update-script,
   nv-codec-headers-12,
@@ -105,3 +105,2 @@
   wrapGAppsHook3,
-  writeShellScript,
   x264,
@@ -522,11 +521,3 @@ stdenv.mkDerivation (finalAttrs: {
   passthru = {
-    updateScript = writeShellScript "update-vlc4" ''
-      set -eu -o pipefail
-      nixpkgs=$(git rev-parse --show-toplevel)
-      package="$nixpkgs/pkgs/by-name/vl/vlc4/package.nix"
-      ${lib.getExe nix-update} "$UPDATE_NIX_ATTR_PATH" \
-        --file "$nixpkgs" \
-        --override-filename "$package" \
-        --version=branch
-    '';
+    updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
   }
```

I ran `nix-update --version=branch` with `UPDATE_NIX_ATTR_PATH=vlc4`. It bumped the version, rev and hash in `pkgs/by-name/vl/vlc4/package.nix` as expected, so `--override-filename` doesn't seem to be needed.
