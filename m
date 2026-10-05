From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vim-full: use Lua 5.5
Date: Mon, 05 Oct 2026 15:52:20 +0000
Message-ID: <570530.rc4185974177@nixpkgs.nixlore.dev>
In-Reply-To: <570530.patch.d4439fe5c746@nixpkgs.nixlore.dev>
References: <570530@nixpkgs.nixlore.dev> <570530.patch.d4439fe5c746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570530#discussion_r4185974177
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/full.nix b/pkgs/applications/editors/vim/full.nix
> @@ -140,10 +140,10 @@ stdenv.mkDerivation {
> [...]
>    )
>    ++ lib.optionals luaSupport [
> -    "--with-lua-prefix=${lua}"
> +    "--with-lua-prefix=${lua5_5}"
>      "--enable-luainterp"
>    ]
> -  ++ lib.optionals lua.pkgs.isLuaJIT [
> +  ++ lib.optionals lua5_5.pkgs.isLuaJIT [

Actually, this throws a wrench... i feel like I can't inline the change to `lua5_5` if it's supposed to dynamically support `luajit`
