From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages.libc: fix build
Date: Mon, 21 Sep 2026 21:19:31 +0000
Message-ID: <564733.rc4066516613@nixpkgs.nixlore.dev>
In-Reply-To: <564733.rc4064384149@nixpkgs.nixlore.dev>
References: <564733@nixpkgs.nixlore.dev> <564733.rc4064384149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564733#discussion_r4066516613
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/libc/default.nix b/pkgs/development/compilers/llvm/common/libc/default.nix
> @@ -69,10 +78,11 @@ stdenv.mkDerivation (finalAttrs: {
>    prePatch = ''
>      cd ../${finalAttrs.pname}
>      chmod -R u+w ../
> +    cd ..

Yeah, I don't like this bit (and I don't understand the initial path change either) - the use of this patch in `compiler-rt` uses `relative = "compiler-rt"`, but here I'd need to use `../compiler-rt` and that doesn't seem to work. Maybe we can use a temporary symlink here instead (rm in `postPatch`), that would also allow for patches for different directories if needed. Also ugly, but in a different way :)
