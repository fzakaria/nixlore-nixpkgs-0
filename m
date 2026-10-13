From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] go_1_{26,27}: stop misusing build script environment variables
Date: Tue, 13 Oct 2026 20:33:08 +0000
Message-ID: <565635.rc4263712625@nixpkgs.nixlore.dev>
In-Reply-To: <565635.rc4263675181@nixpkgs.nixlore.dev>
References: <565635@nixpkgs.nixlore.dev> <565635.rc4263675181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565635#discussion_r4263712625
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/go/1.27.nix b/pkgs/development/compilers/go/1.27.nix
> @@ -92,10 +93,9 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    // lib.optionalAttrs isCross {
> -    # {CC,CXX}_FOR_TARGET must be only set for cross compilation case as go expect those
> -    # to be different from CC/CXX
> -    CC_FOR_TARGET = "${targetCC}/bin/${targetCC.targetPrefix}cc";
> -    CXX_FOR_TARGET = "${targetCC}/bin/${targetCC.targetPrefix}c++";
> +    # {CC,CXX}_FOR_TARGET is the compiler for the OS/arch we're building for
> +    CC_FOR_TARGET = "${stdenv.cc}/bin/${stdenv.cc.targetPrefix}cc";
> +    CXX_FOR_TARGET = "${stdenv.cc}/bin/${stdenv.cc.targetPrefix}c++";

From [make.bash](https://go.dev/src/make.bash):
```
# GOARCH: The target architecture for installed packages and tools.
...
# CC_FOR_TARGET: Command line to run to compile C code for GOARCH.
```
In this case "target" is what Nixpkgs would call the hostPlatform, it's a mismatch in terminologies which creates confusion. (Note specifically that it's the target for "tools", i.e. the toolchain, and the go stdenv packages which come with it.)
