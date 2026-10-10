From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages.libc: fix build
Date: Sat, 10 Oct 2026 14:41:52 +0000
Message-ID: <564733.rc4237979915@nixpkgs.nixlore.dev>
In-Reply-To: <564733.rc4064384149@nixpkgs.nixlore.dev>
References: <564733@nixpkgs.nixlore.dev> <564733.rc4064384149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564733#discussion_r4237979915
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

Since there was already some directory changing going on I'll leave it as-is then, being able to use `patches` as normal has some clarity value of its own I think.
