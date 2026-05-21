From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ultrastardx: on darwin
Date: Thu, 21 May 2026 00:47:24 +0000
Message-ID: <521960.rc3277968792@nixpkgs.nixlore.dev>
In-Reply-To: <521960.rc3277448264@nixpkgs.nixlore.dev>
References: <521960@nixpkgs.nixlore.dev> <521960.rc3277448264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521960#discussion_r3277968792
X-GitHub-Login: viraptor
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

I don't think this is a reasonable thing to include in a specific package. We don't protect against it anywhere else as far as I can tell. Even then a hack for packages which aren't supposed to be built `--impure` would be to strip everything that's not in `/nix/store` rather than singling out homebrew (what about macports and others?).
Let's not include that here - if you inject homebrew libraries into your environment that will break more things than this package and is your local choice.
