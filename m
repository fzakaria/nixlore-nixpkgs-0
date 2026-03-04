From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildLuarocksPackage: fix cross compilation wrapping
Date: Wed, 04 Mar 2026 21:56:59 +0000
Message-ID: <481511.rc2886346457@nixpkgs.nixlore.dev>
In-Reply-To: <481511.patch.7b9e4c759583@nixpkgs.nixlore.dev>
References: <481511@nixpkgs.nixlore.dev> <481511.patch.7b9e4c759583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481511#discussion_r2886346457
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/lua-5/build-luarocks-package.nix b/pkgs/development/interpreters/lua-5/build-luarocks-package.nix
> @@ -156,7 +158,7 @@ let
>                # closure, as it doesn't have a rock tree :)
>                # luaLib.hasLuaModule
>                requiredLuaRocks = lib.filter luaLib.hasLuaModule (
> -                lua.pkgs.requiredLuaModules (self.finalPackage.nativeBuildInputs ++ self.propagatedBuildInputs)
> +                lua.pkgs.requiredLuaModules ([ luarocks_bootstrap ] ++ self.propagatedBuildInputs)

Breaks native compilation of `luaPackages.tree-sitter-http`  which has `nativeBuildInputs = [ luarocks-build-treesitter-parser ];`
(Cross was already broken due to unrelated rust issues)

As for the `externalDepsGenerated` change it does not break or change the files in the output and I think it can be safely removed as external deps would only be libs and I hope no one is putting them in `nativeBuildInputs` even outside of nixpkgs for lua packages
