From: "Patryk27" <Patryk27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages.libc: fix build
Date: Mon, 21 Sep 2026 16:58:33 +0000
Message-ID: <564733.rc4064444527@nixpkgs.nixlore.dev>
In-Reply-To: <564733.rc4064384149@nixpkgs.nixlore.dev>
References: <564733@nixpkgs.nixlore.dev> <564733.rc4064384149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564733#discussion_r4064444527
X-GitHub-Login: Patryk27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/libc/default.nix b/pkgs/development/compilers/llvm/common/libc/default.nix
> @@ -69,10 +78,11 @@ stdenv.mkDerivation (finalAttrs: {
>    prePatch = ''
>      cd ../${finalAttrs.pname}
>      chmod -R u+w ../
> +    cd ..

Right, nevermind - they are needed, since otherwise the patch doesn't apply, I suppose.
