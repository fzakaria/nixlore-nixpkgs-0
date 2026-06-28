From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] craftos-pc,craftos-pc-accelerated: add accelerated variant
Date: Sun, 28 Jun 2026 16:12:47 +0000
Message-ID: <532060.rc3488163421@nixpkgs.nixlore.dev>
In-Reply-To: <532060.patch.5d055caf2551@nixpkgs.nixlore.dev>
References: <532060@nixpkgs.nixlore.dev> <532060.patch.5d055caf2551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532060#discussion_r3488163421
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/craftos-pc/package.nix b/pkgs/by-name/cr/craftos-pc/package.nix
> @@ -24,23 +25,43 @@ let
> [...]
> +  luaSrc = if enableLuaJIT then craftos2-luajit else craftos2-lua;
> +  luaLib =
> +    if enableLuaJIT then
> +      "libluajit-craftos.so"
> +    else
> +      "liblua${stdenv.hostPlatform.extensions.sharedLibrary}";
> +
> +  binName = if enableLuaJIT then "craftos-luajit" else "craftos";

```suggestion
  binName = "craftos" + lib.oiptionalString "-luajit";
```
