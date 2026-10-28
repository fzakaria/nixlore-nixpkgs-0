From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] go_1_{26,27}: stop misusing build script environment variables
Date: Wed, 28 Oct 2026 17:08:05 +0000
Message-ID: <565635.rc4403685060@nixpkgs.nixlore.dev>
In-Reply-To: <565635.patch.fee211b582c3@nixpkgs.nixlore.dev>
References: <565635@nixpkgs.nixlore.dev> <565635.patch.fee211b582c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565635#discussion_r4403685060
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/go/1.26.nix b/pkgs/development/compilers/go/1.26.nix
> @@ -92,10 +86,9 @@ stdenv.mkDerivation (finalAttrs: {
>      GOROOT_BOOTSTRAP = "${goBootstrap}/share/go";
>    }
>    // lib.optionalAttrs isCross {
> -    # {CC,CXX}_FOR_TARGET must be only set for cross compilation case as go expect those
> -    # to be different from CC/CXX
> -    CC_FOR_TARGET = "${targetCC}/bin/${targetCC.targetPrefix}cc";
> -    CXX_FOR_TARGET = "${targetCC}/bin/${targetCC.targetPrefix}c++";
> +    # {CC,CXX}_FOR_TARGET is the compiler for the OS/arch we're building for

Clarify in comments: the host platform of the compiler being built in this derivation = target platform according to the go compiler's build system
