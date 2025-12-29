From: "peterwaller-arm" <peterwaller-arm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages.compiler-rt: fix nolibc build
Date: Mon, 29 Dec 2025 09:25:03 +0000
Message-ID: <473755.rc2650541230@nixpkgs.nixlore.dev>
In-Reply-To: <473755.rc2648433746@nixpkgs.nixlore.dev>
References: <473755@nixpkgs.nixlore.dev> <473755.rc2648433746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473755#discussion_r2650541230
X-GitHub-Login: peterwaller-arm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/compiler-rt/default.nix b/pkgs/development/compilers/llvm/common/compiler-rt/default.nix
> @@ -61,6 +60,7 @@ stdenv.mkDerivation (finalAttrs: {
>          ''
>          + ''
>            cp -r ${monorepoSrc}/compiler-rt "$out"
> +          cp -r ${monorepoSrc}/llvm "$out"

Unlikely; compiler-rt is for runtime things, rather than llvm infrastructure. My expectation is that this is needed for various cmake infrastructure or common definitions. You can see the warning in the OP's screenshot showing that the non-monorepo layout where the llvm directory is missing is not a supported layout in LLVM.
