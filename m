From: "Patryk27" <Patryk27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages.libc: fix build
Date: Mon, 21 Sep 2026 16:51:12 +0000
Message-ID: <564733.rc4064384149@nixpkgs.nixlore.dev>
In-Reply-To: <564733.patch.2ac6bb3f1b74@nixpkgs.nixlore.dev>
References: <564733@nixpkgs.nixlore.dev> <564733.patch.2ac6bb3f1b74@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564733#discussion_r4064384149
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

Hmm, are those changes to prePatch and postPatch needed?

I could easily picture someone getting bamboozled by those sudden path changes here (especially since this can break custom hooks people might have set up privately).
