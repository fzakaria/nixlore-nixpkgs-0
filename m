From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] luaPackages.wrapLua: Fix the wrapper on cross
Date: Tue, 20 Jan 2026 13:28:56 +0000
Message-ID: <481464.rc2708364381@nixpkgs.nixlore.dev>
In-Reply-To: <481464.rc2708342831@nixpkgs.nixlore.dev>
References: <481464@nixpkgs.nixlore.dev> <481464.rc2708342831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481464#discussion_r2708364381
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

Was added here https://github.com/nixos/nixpkgs/commit/011911bc5465d009fcc9f7a92ee741761e091d3a
