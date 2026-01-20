From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] luaPackages.wrapLua: Fix the wrapper on cross
Date: Tue, 20 Jan 2026 13:23:26 +0000
Message-ID: <481464.rc2708342831@nixpkgs.nixlore.dev>
In-Reply-To: <481464.patch.e1e2f27c78a0@nixpkgs.nixlore.dev>
References: <481464@nixpkgs.nixlore.dev> <481464.patch.e1e2f27c78a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481464#discussion_r2708342831
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/lua-5/build-luarocks-package.nix b/pkgs/development/interpreters/lua-5/build-luarocks-package.nix
> @@ -142,7 +142,7 @@ let
>          luarocksConfig =
>            let
>              externalDepsGenerated = lib.filter (drv: !drv ? luaModule) (
> -              self.nativeBuildInputs ++ self.propagatedBuildInputs ++ self.buildInputs
> +              self.finalPackage.nativeBuildInputs ++ self.propagatedBuildInputs ++ self.buildInputs

This wasn't made with cross in mind so dunno if the `buildHost` should be picked or the `hostTarget`
If the `hostTarget` should be picked then the list has to be mapped and `x.__spliced.hostTarget` picked
