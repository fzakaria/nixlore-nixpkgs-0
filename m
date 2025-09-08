From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/4]_haskellPackages.*:_don=E2=80=99t_depend_on_GHC?= =?utf-8?q?=E2=80=99s_LLVM_version?=
Date: Mon, 08 Sep 2025 15:32:45 +0000
Message-ID: <441101.rc2330615919@nixpkgs.nixlore.dev>
In-Reply-To: <441101.rc2329478024@nixpkgs.nixlore.dev>
References: <441101@nixpkgs.nixlore.dev> <441101.rc2329478024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441101#discussion_r2330615919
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

Right, so bumping LLVM in the LLVM dropping PR will actually break these two packages, because the patches haven’t been applied yet.

But it seems like upstream planned to drop the `-fllvm` all the way back in 2017. So maybe we should just patch `-fllvm` out of the two packages that force it, instead?
