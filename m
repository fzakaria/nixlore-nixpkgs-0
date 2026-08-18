From: "pmarreck" <pmarreck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] compiler-rt: fix MinGW atomic runtime bootstrap
Date: Tue, 18 Aug 2026 02:40:09 +0000
Message-ID: <539430.rc3800542826@nixpkgs.nixlore.dev>
In-Reply-To: <539430.rc3800330515@nixpkgs.nixlore.dev>
References: <539430@nixpkgs.nixlore.dev> <539430.rc3800330515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539430#discussion_r3800542826
X-GitHub-Login: pmarreck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/compiler-rt/default.nix b/pkgs/development/compilers/llvm/common/compiler-rt/default.nix
> @@ -214,7 +215,7 @@ stdenv.mkDerivation (finalAttrs: {
>        # Fixes https://github.com/NixOS/nixpkgs/issues/393603
>        (lib.cmakeBool "COMPILER_RT_DISABLE_AARCH64_FMV" true)
>    ++ lib.optionals withAtomics [
> -    (lib.cmakeBool "COMPILER_RT_EXCLUDE_ATOMIC_BUILTIN" (!withAtomicsLib))
> +    (lib.cmakeBool "COMPILER_RT_EXCLUDE_ATOMIC_BUILTIN" withAtomicsLib)

I asked 5.6 Sol to investigate the possible downstream negative effects of this latent bug:

> So could there have been any latent downstream effects of this errant value that might still be hidden bugs, potentially?

and it stated:

Yes, potentially—but the blast radius is constrained.

The erroneous value was introduced with compiler-rt’s libatomic support in March 2026, not inherited from the dawn of Unix. It primarily affects LLVM-based stdenvs where `withAtomics` is enabled.

Two possible downstream bug classes:

- Shared-library platforms: atomics existed in both `builtins.a` and the shared runtime. Programs could silently link the static copy, giving different EXEs/DSOs independent lock tables. That can produce rare data races only for non-lock-free atomics crossing module boundaries—the exact horror Greg’s test targeted.
- Static platforms: the inversion could exclude atomics from `builtins.a` while also declining to build the shared runtime. Consumers using non-lock-free atomics would then fail to link with missing `__atomic_*` symbols.

There is already one demonstrated downstream consequence: [[issue #506348](https://github.com/NixOS/nixpkgs/issues/506348)](https://github.com/NixOS/nixpkgs/issues/506348) shows MinGW compiling `atomic.c` into `builtins` with pthread support and then failing because `pthread.h` was unavailable. That log is practically the inverted Boolean caught in flagrante delicto.

Why more bugs may remain unnoticed:

- Ordinary 1-, 2-, 4-, and 8-byte atomics are generally hardware lock-free on common targets.
- The runtime is exercised mainly by odd-sized structures, some 16-byte atomics, or weaker architectures.
- The worst correctness bug requires multiple dynamically linked modules plus contention.
- A normal build or single-process functional test will happily wave it through.

The fix may also expose downstream build bugs: software that accidentally relied on `builtins.a` supplying non-lock-free atomics without explicitly linking `-latomic` may begin failing to link. That would be a compatibility consequence, but the downstream package was relying on the unintended arrangement.

Existing binaries are not retroactively repaired. Nix will give rebuilt derivations new store paths, but old binaries and external artifacts remain as compiled.

So: yes, plausible latent bugs; no, probably not a widespread silent corruption festival. The credible danger zone is LLVM toolchains plus non-lock-free atomics plus static-only or cross-DSO use. An artifact-level symbol test and reverse-dependency builds would be the proportionate follow-up.
