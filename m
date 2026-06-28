From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] craftos-pc,craftos-pc-accelerated: add accelerated variant
Date: Sun, 28 Jun 2026 16:12:17 +0000
Message-ID: <532060.rc3488162849@nixpkgs.nixlore.dev>
In-Reply-To: <532060.patch.5d055caf2551@nixpkgs.nixlore.dev>
References: <532060@nixpkgs.nixlore.dev> <532060.patch.5d055caf2551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532060#discussion_r3488162849
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/craftos-pc/package.nix b/pkgs/by-name/cr/craftos-pc/package.nix
> @@ -24,23 +25,43 @@ let
> [...]
> +
> +  binName = if enableLuaJIT then "craftos-luajit" else "craftos";
>  in
>  
> -stdenv.mkDerivation rec {
> -  pname = "craftos-pc";
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = if enableLuaJIT then "craftos-pc-accelerated" else "craftos-pc";

```suggestion
  pname = "craftos-pc" + lib.oiptionalString "-accelerated";
```
