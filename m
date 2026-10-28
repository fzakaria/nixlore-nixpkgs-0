From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] go_1_{26,27}: stop misusing build script environment variables
Date: Wed, 28 Oct 2026 18:54:08 +0000
Message-ID: <565635.rc4404785424@nixpkgs.nixlore.dev>
In-Reply-To: <565635.rc4403718542@nixpkgs.nixlore.dev>
References: <565635@nixpkgs.nixlore.dev> <565635.rc4403718542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565635#discussion_r4404785424
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/go/1.26.nix b/pkgs/development/compilers/go/1.26.nix
> @@ -108,8 +101,7 @@ stdenv.mkDerivation (finalAttrs: {
>      export PATH=$(pwd)/bin:$PATH
>  
>      ${lib.optionalString isCross ''
> -      # Independent from host/target, CC should produce code for the building system.
> -      # We only set it when cross-compiling.
> +      # "Command line to run to compile C code for GOHOSTARCH."
>        export CC=${buildPackages.stdenv.cc}/bin/cc

Actually, looking at it some more, I believe that line refers to the embedding behavior (the same behavior that caused the issue Whispers described above). "If CC_FOR_TARGET is not set when the toolchain is built (make.bash or all.bash)" refers to how CC_FOR_TARGET is the compiled-in default CC (see the note below that part: "Setting CC is not necessary if the toolchain is built with CC_FOR_TARGET set."). Then, the second clause says how you use a cross-compiler/wrapper script when compiling with the built toolchain if you hadn't set that variable. Notice how the second command is actually using the `go` binary, while the first command is just running the build script.

(It's my opinion that that embedding behavior is in most cases incorrect, but I'm still waiting for feedback from upstream on that)
