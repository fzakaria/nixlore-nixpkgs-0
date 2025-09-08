From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/4]_haskellPackages.*:_don=E2=80=99t_depend_on_GHC?= =?utf-8?q?=E2=80=99s_LLVM_version?=
Date: Mon, 08 Sep 2025 17:31:12 +0000
Message-ID: <441101.rc2330894502@nixpkgs.nixlore.dev>
In-Reply-To: <441101.rc2329478024@nixpkgs.nixlore.dev>
References: <441101@nixpkgs.nixlore.dev> <441101.rc2329478024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441101#discussion_r2330894502
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
> @@ -524,7 +524,7 @@ builtins.intersectAttrs super {
>      );
>  
>    # Needs help finding LLVM.
> -  spaceprobe = addBuildTool self.buildHaskellPackages.llvmPackages.llvm super.spaceprobe;
> +  spaceprobe = addBuildTool pkgs.buildPackages.llvmPackages.llvm super.spaceprobe;

I have updated the `cabal2nix` PR and this one to do this instead. Both of the packages continue to build for me on `aarch64-darwin`.
