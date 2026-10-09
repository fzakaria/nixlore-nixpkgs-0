From: "peterwaller-arm" <peterwaller-arm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages.libc: fix build
Date: Fri, 09 Oct 2026 19:08:56 +0000
Message-ID: <564733.rc4233655473@nixpkgs.nixlore.dev>
In-Reply-To: <564733.rc4064384149@nixpkgs.nixlore.dev>
References: <564733@nixpkgs.nixlore.dev> <564733.rc4064384149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564733#discussion_r4233655473
X-GitHub-Login: peterwaller-arm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/libc/default.nix b/pkgs/development/compilers/llvm/common/libc/default.nix
> @@ -69,10 +78,11 @@ stdenv.mkDerivation (finalAttrs: {
>    prePatch = ''
>      cd ../${finalAttrs.pname}
>      chmod -R u+w ../
> +    cd ..

The only other alternative I see is to apply the patch like below instead of using patches. FWIW I think the change seems reasonable to me; but but I guess the risk of breaking hooks is there.
```
  (
    cd ../compiler-rt
    patch -p1 < <compiler-rt-relative-patch>
  )
```
