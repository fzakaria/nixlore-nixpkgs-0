From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] craftos-pc,craftos-pc-accelerated: add accelerated variant
Date: Sun, 28 Jun 2026 16:14:19 +0000
Message-ID: <532060.rc3488165406@nixpkgs.nixlore.dev>
In-Reply-To: <532060.patch.5d055caf2551@nixpkgs.nixlore.dev>
References: <532060@nixpkgs.nixlore.dev> <532060.patch.5d055caf2551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532060#discussion_r3488165406
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/craftos-pc/package.nix b/pkgs/by-name/cr/craftos-pc/package.nix
> @@ -24,23 +25,43 @@ let
> [...]
>    inherit version;
>  
>    src = fetchFromGitHub {
>      owner = "MCJack123";
>      repo = "craftos2";
> -    rev = "v${version}";
> -    hash = "sha256-DbxAsXxpsa42dF6DaLmgIa+Hs/PPqJ4dE97PoKxG2Ig=";
> +    rev = if enableLuaJIT then "v${version}-luajit" else "v${version}";

```suggestion
    rev = "v${version}${lib.optionalString enableLuaJIT "-luajit"}";
```
