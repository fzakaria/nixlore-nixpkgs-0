From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] luaPackages.wrapLua: Fix the wrapper on cross
Date: Tue, 20 Jan 2026 13:19:54 +0000
Message-ID: <481464.rc2708329872@nixpkgs.nixlore.dev>
In-Reply-To: <481464.patch.b596934b7a05@nixpkgs.nixlore.dev>
References: <481464@nixpkgs.nixlore.dev> <481464.patch.b596934b7a05@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481464#discussion_r2708329872
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/lua-packages.nix b/pkgs/top-level/lua-packages.nix
> @@ -65,9 +65,7 @@ rec {
>      ;
>  
>    # wraps programs in $out/bin with valid LUA_PATH/LUA_CPATH
> -  wrapLua = callPackage ../development/interpreters/lua-5/wrap-lua.nix {
> -    inherit (pkgs.buildPackages) makeSetupHook makeWrapper;
> -  };
> +  wrapLua = callPackage ../development/interpreters/lua-5/wrap-lua.nix { };

@doronbehar Actually, the hook itself is okay, the problem lies in build-luarocks-package.nix

[Specifically these `self.nativeBuildInputs`](https://github.com/NixOS/nixpkgs/blob/c5dd96e909d0c958aab2502dbd8c4a0cd11756dc/pkgs/development/interpreters/lua-5/build-luarocks-package.nix#L145-L160)
take the hostTarget makeWrapper from nativeBuildInputs ([because the default package is hostTarget](https://github.com/NixOS/nixpkgs/blob/22cdd1f557e9bb71560e61e0e758eac38846af72/pkgs/top-level/splice.nix#L33)) before [mkDerivation has done it's dependency picking](https://github.com/NixOS/nixpkgs/blob/f111ac96ac31f96fcf6e20a217717adbe662460a/pkgs/stdenv/generic/make-derivation.nix#L494)


Changing them to `self.finalPackage.nativeBuildInputs` will get the derivation `mkDerivation` chose from __spliced


I made `makeWrapper` throw when someone tries to use the buildHost version of it in cross because it was a common mistake https://github.com/NixOS/nixpkgs/blob/2f4c09c38f43bb763568e835652e6a6dc569460c/pkgs/top-level/all-packages.nix#L720
