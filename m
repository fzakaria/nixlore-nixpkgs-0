From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grub2: refactor platforms logic, avoid abusing `meta.broken`
Date: Sun, 03 Aug 2025 16:41:49 +0000
Message-ID: <428878.rc2250044780@nixpkgs.nixlore.dev>
In-Reply-To: <428878.patch.f92169c861c2@nixpkgs.nixlore.dev>
References: <428878@nixpkgs.nixlore.dev> <428878.patch.f92169c861c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428878#discussion_r2250044780
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/grub/default.nix b/pkgs/tools/misc/grub/default.nix
> @@ -653,16 +659,13 @@ stdenv.mkDerivation rec {
> [...]
> -        [
> -          "x86_64-linux"
> -          "i686-linux"
> -        ]
> +      if efiSupport then
> +        (lib.mapAttrsToList (name: _: name) efiSystemsBuild)
> +      else if xenSupport then
> +        (lib.mapAttrsToList (name: _: name) xenSystemsBuild)

I think these can just be:

```suggestion
      if efiSupport then
        lib.attrNames efiSystemsBuild
      else if xenSupport then
        lib.attrNames xenSystemsBuild
```
