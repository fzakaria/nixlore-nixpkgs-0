From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ultrastardx: on darwin
Date: Sat, 23 May 2026 16:27:02 +0000
Message-ID: <521960.rc3293128274@nixpkgs.nixlore.dev>
In-Reply-To: <521960.rc3277448264@nixpkgs.nixlore.dev>
References: <521960@nixpkgs.nixlore.dev> <521960.rc3277448264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521960#discussion_r3293128274
X-GitHub-Login: dwt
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

For other projects, I had to include patches upstream to allow direct configuration where to get a specific package from in their setup / configure code. What I would recommend is to enable the build sandbox for your nix on darwin, as that gets rid of all non nix build dependencies reliably.

```
❯ nix config show | rg 'sandbox ='
sandbox = relaxed
```
