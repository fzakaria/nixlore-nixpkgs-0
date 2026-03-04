From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildLuarocksPackage: fix cross compilation wrapping
Date: Wed, 04 Mar 2026 17:30:16 +0000
Message-ID: <481511.rc2885119457@nixpkgs.nixlore.dev>
In-Reply-To: <481511.patch.7b9e4c759583@nixpkgs.nixlore.dev>
References: <481511@nixpkgs.nixlore.dev> <481511.patch.7b9e4c759583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481511#discussion_r2885119457
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/lua-5/wrap-lua.nix b/pkgs/development/interpreters/lua-5/wrap-lua.nix
> @@ -9,6 +9,8 @@
>  makeSetupHook {
>    name = "wrap-lua-hook";
>    propagatedBuildInputs = [ makeWrapper ];
> -  substitutions.executable = lua.interpreter;
> -  substitutions.lua = lua;

`lua5.2-luafilesystem-1.9.0-1-aarch64-unknown-linux-gnu> /nix/store/qhhs6q81ph52s144cyfhkkdj5czxfw8d-wrap-lua-hook/nix-support/setup-hook: line 6: @lua@/nix-support/utils.sh: No such file or directory

Functionally it doesn't matter whether it's changed to `luaBuild` or `luaHost`, I suppose `luaBuild` makes more sense because it's used during build
