From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages.compiler-rt: only patch Python scripts for native compilation to prevent infinite recursion
Date: Tue, 17 Nov 2026 18:09:54 +0000
Message-ID: <589599.rc4603773373@nixpkgs.nixlore.dev>
In-Reply-To: <589599.patch.de89d2c23250@nixpkgs.nixlore.dev>
References: <589599@nixpkgs.nixlore.dev> <589599.patch.de89d2c23250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589599#discussion_r4603773373
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/compiler-rt/default.nix b/pkgs/development/compilers/llvm/common/compiler-rt/default.nix
> @@ -139,9 +139,9 @@ stdenv.mkDerivation (finalAttrs: {
>    buildInputs =
>      lib.optionals
>        # python3 is only used to patch shebangs for helper scripts, only include it if possible
> -      (havePython3 && !stdenv.hostPlatform.useLLVM)
> +      (havePython3 && stdenv.hostPlatform == stdenv.buildPlatform)

```suggestion
      (havePython3 && !stdenv.hostPlatform.useLLVM && stdenv.hostPlatform == stdenv.buildPlatform)
```
Can we do both, actually?
