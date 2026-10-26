From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] go_1_{26,27}: stop misusing build script environment variables
Date: Mon, 26 Oct 2026 22:12:17 +0000
Message-ID: <565635.rc4383088681@nixpkgs.nixlore.dev>
In-Reply-To: <565635.rc4263675181@nixpkgs.nixlore.dev>
References: <565635@nixpkgs.nixlore.dev> <565635.rc4263675181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565635#discussion_r4383088681
X-GitHub-Login: RossSmyth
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

I would mainly like someone on the Go team to clarify, because my reading of it is that their offsets differ from ours, and thus autotools and most other projects. 

1. https://github.com/golang/go/blob/99291162c37ecb701486cf3e93b33d30f1655908/src/make.bash#L10-L13

This says "on the current machine", which means that to them "host" is the platform that is currently executing, and thus what we would call "build". 

2. https://github.com/golang/go/blob/99291162c37ecb701486cf3e93b33d30f1655908/src/make.bash#L15

They do not define "target", but based upon the previous variable, I can only conclude that this is the target of the Go compiler that will be building the compiler. This makes sense because Go is multitarget, so you set this variable at runtime to set your target. But it misaligns with how we build compilers, and we would usually call this HOST.

3. https://github.com/golang/go/blob/99291162c37ecb701486cf3e93b33d30f1655908/src/make.bash#L40

Since they define "target" as "where the compiler we are currently building will run," we would call this "HOST".


https://github.com/golang/go/issues/51306#issuecomment-1047286830

Does seem to confirm this. 


Further reading seems to show that ["CC_FOR_TARGET" is optional](https://github.com/golang/go/blob/99291162c37ecb701486cf3e93b33d30f1655908/misc/ios/README#L10). But it may be easier at this time to continue settings it.

So I think the main mixup is that for Go, TARGET is a runtime property (of the compiler), while for Nix it is generally at build time. 

With this in mind I'll review the code sometime later.
