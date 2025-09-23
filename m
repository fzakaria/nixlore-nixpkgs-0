From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] renoise: use LuaLS from nixpkgs
Date: Tue, 23 Sep 2025 03:21:34 +0000
Message-ID: <430055.rc2370959429@nixpkgs.nixlore.dev>
In-Reply-To: <430055.patch.b5ad2d44bdb2@nixpkgs.nixlore.dev>
References: <430055@nixpkgs.nixlore.dev> <430055.patch.b5ad2d44bdb2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430055#discussion_r2370959429
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/renoise/package.nix b/pkgs/by-name/re/renoise/package.nix
> @@ -91,6 +92,17 @@ stdenv.mkDerivation rec {
> [...]
> +
> +    rm -r $LuaLS
> +    mkdir -p $LuaLS/bin
> +
> +    pushd $LuaLS/bin
> +      platform="linux_${platforms.${stdenv.system}.archSuffix}"
> +      ln -s ${lua-language-server}/bin/lua-language-server lua-language-server-$platform
> +    popd

```suggestion
    ln -s ${lib.getExe lua-language-server} $LuaLS/bin/lua-language-server-linux_${platforms.${stdenv.system}.archSuffix}
```
