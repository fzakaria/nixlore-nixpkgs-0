From: "philocalyst" <philocalyst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ultrastardx: on darwin
Date: Wed, 20 May 2026 23:21:15 +0000
Message-ID: <521960.rc3277729329@nixpkgs.nixlore.dev>
In-Reply-To: <521960.rc3277448264@nixpkgs.nixlore.dev>
References: <521960@nixpkgs.nixlore.dev> <521960.rc3277448264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521960#discussion_r3277729329
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ul/ultrastardx/package.nix b/pkgs/by-name/ul/ultrastardx/package.nix
> @@ -54,25 +57,61 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -    let
> -      items = lib.concatMapStringsSep " " (x: "-rpath ${lib.getLib x}/lib") sharedLibs;
> -    in
> -    ''
> -      export NIX_LDFLAGS="$NIX_LDFLAGS ${items}"
> -    '';
> +  preConfigure = lib.optionalString stdenv.isDarwin ''
> +    # Homebrew is not available in the Nix sandbox; strip it so the configure

I think this is a fault of me and my nix-darwin setup leaking brew into the env, which triggers the build step here to use the brew lib dir instead of the default.

```console
    if command -v brew >/dev/null 2>&1; then
        MACOS_PACKAGING="brew"
        MACOS_PACKAGING_LIBDIR="$(brew --prefix)/lib"
```

Figured that if other darwin folks had to rebuild on their machine this would be an issue for them.
