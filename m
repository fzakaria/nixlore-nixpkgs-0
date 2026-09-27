From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] go_1_{26,27}: stop misusing build script environment variables
Date: Sun, 27 Sep 2026 23:17:53 +0000
Message-ID: <565635.rc4117420177@nixpkgs.nixlore.dev>
In-Reply-To: <565635.rc4117349567@nixpkgs.nixlore.dev>
References: <565635@nixpkgs.nixlore.dev> <565635.rc4117349567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565635#discussion_r4117420177
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/go/1.26.nix b/pkgs/development/compilers/go/1.26.nix
> @@ -92,10 +86,9 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    // lib.optionalAttrs isCross {
> -    # {CC,CXX}_FOR_TARGET must be only set for cross compilation case as go expect those
> -    # to be different from CC/CXX
> -    CC_FOR_TARGET = "${targetCC}/bin/${targetCC.targetPrefix}cc";
> -    CXX_FOR_TARGET = "${targetCC}/bin/${targetCC.targetPrefix}c++";
> +    # {CC,CXX}_FOR_TARGET is the compiler for the OS/arch we're building for
> +    CC_FOR_TARGET = "${stdenv.cc}/bin/${stdenv.cc.targetPrefix}cc";
> +    CXX_FOR_TARGET = "${stdenv.cc}/bin/${stdenv.cc.targetPrefix}c++";

> I'll look into this, thanks for the thorough investigation. This makes me wonder if the intent of those variables is just for embedding the path at build-time, and they're not actually used during the build process? If so, I speculate that we may be able to just omit them and let it use the defaults within the build environment.

actually, that would make a ton of sense. afaik the go compiler is supposed to be a pure go program, with no cgo involved, so i don't know why a c compiler would be needed. let me do some testing…
