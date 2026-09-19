From: "peterwaller-arm" <peterwaller-arm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] llvmPackages.*: fix shebangs
Date: Sat, 19 Sep 2026 08:31:49 +0000
Message-ID: <564731.rc4052669764@nixpkgs.nixlore.dev>
In-Reply-To: <564731.patch.1ab2a3ff79f2@nixpkgs.nixlore.dev>
References: <564731@nixpkgs.nixlore.dev> <564731.patch.1ab2a3ff79f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564731#discussion_r4052669764
X-GitHub-Login: peterwaller-arm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/compiler-rt/default.nix b/pkgs/development/compilers/llvm/common/compiler-rt/default.nix
> @@ -128,7 +128,10 @@ stdenv.mkDerivation (finalAttrs: {
>    ]
>    ++ lib.optionals stdenv.hostPlatform.isDarwin [ jq ];
>    buildInputs =
> -    lib.optional (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isRiscV) linuxHeaders
> +    lib.optionals (!stdenv.hostPlatform.useLLVM) [
> +      python3 # FIXME: infinite recursion for pkgsLLVM

The infinite recursion here is highlighting a code smell/surprise for me. Why would compiler-rt, which I think of as producing libraries, require the final python, as opposed to a build python? To answer my own question, it's because of some helper python scripts compiler-rt ships.

It would be nice to make this not special. I guess the route is something like introducing a compiler-rt-buildpkgs-python. On native this would be compiler-rt-libc, but for LLVM builds it would use buildPackages.python3 in nativeBuildInputs and introduce a wrapper for final compiler-rt which passes-through the dev output but makes a new /bin/ output substituting the correct python3 interpreter (which depends on compiler-rt-buildpkgs-python).

@SFrijters @RossComputerGuy any thoughts?
I don't want to block this PR on my suggestion. I think the PR is ready to go in, what I'm talking about here is minor polish (at the expense of a little complexity). If we decide we don't want to do it then maybe the FIXME could become a documentation note about what is not supported unless a significant enough use case comes along.
