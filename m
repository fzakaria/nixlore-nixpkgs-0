From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gf: correct postPatch declaration
Date: Sun, 08 Feb 2026 03:33:11 +0000
Message-ID: <487724.rc2778447434@nixpkgs.nixlore.dev>
In-Reply-To: <487724.patch.3f14eb3efc62@nixpkgs.nixlore.dev>
References: <487724@nixpkgs.nixlore.dev> <487724.patch.3f14eb3efc62@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487724#discussion_r2778447434
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gf/gf/package.nix b/pkgs/by-name/gf/gf/package.nix
> @@ -39,14 +39,13 @@ stdenv.mkDerivation {
> [...]
>  
> -  postPatch = [
> +  postPatch =
>      (lib.optionalString withExtensions ''
>        cp ./extensions_v5/extensions.cpp .
>      '')
> -    (lib.optionalString (pluginsFile != null) ''
> +    + (lib.optionalString (pluginsFile != null) ''

```suggestion
    + lib.optionalString (pluginsFile != null) ''
```
