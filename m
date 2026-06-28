From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] craftos-pc,craftos-pc-accelerated: add accelerated variant
Date: Sun, 28 Jun 2026 16:13:45 +0000
Message-ID: <532060.rc3488164707@nixpkgs.nixlore.dev>
In-Reply-To: <532060.patch.5d055caf2551@nixpkgs.nixlore.dev>
References: <532060@nixpkgs.nixlore.dev> <532060.patch.5d055caf2551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532060#discussion_r3488164707
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/craftos-pc/package.nix b/pkgs/by-name/cr/craftos-pc/package.nix
> @@ -24,23 +25,43 @@ let
> [...]
>    craftos2-rom = fetchFromGitHub {
>      owner = "McJack123";
>      repo = "craftos2-rom";
>      rev = "v${version}";
>      hash = "sha256-YidLt/JLwBMW0LMo5Q5PV6wGhF0J72FGX+iWYn6v0Z4=";
>    };
> +
> +  luaDir = if enableLuaJIT then "craftos2-luajit" else "craftos2-lua";

```suggestion
  luaDir = "craftos2-" + if enableLuaJIT then "luajit" else "lua";
```
