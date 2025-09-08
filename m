From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] llvmPackages_{12,13,14,15,16,17}: drop
Date: Mon, 08 Sep 2025 16:12:47 +0000
Message-ID: <440273.rc2330725282@nixpkgs.nixlore.dev>
In-Reply-To: <440273.rc2326754089@nixpkgs.nixlore.dev>
References: <440273@nixpkgs.nixlore.dev> <440273.rc2326754089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440273#discussion_r2330725282
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/update.sh b/pkgs/development/compilers/llvm/update.sh
> @@ -20,36 +20,10 @@ sed -Ei \
>  
>  readonly ATTRSET="llvmPackages_$VERSION_MAJOR"
>  
> -if [ "$VERSION_MAJOR" -ge "14" ]; then
> -  readonly SOURCES=(
> -    "llvm.monorepoSrc"
> -  )

I think you are misreading the script, and that my changes are correct. The diff is presented in a confusing way, which doesn’t help.

Here is the base state:

```bash
if [ "$VERSION_MAJOR" -ge "14" ]; then
  readonly SOURCES=(
    "llvm.monorepoSrc"
  )
elif [ "$VERSION_MAJOR" -eq "13" ]; then
  readonly SOURCES=(
    "llvm.src"
  )
else
  readonly SOURCES=(
    "clang-unwrapped.src"
    "compiler-rt.src"
    "clang-unwrapped.clang-tools-extra_src"
    "libcxx.src"
    "libcxxabi.src"
    "libunwind.src"
    "lld.src"
    "lldb.src"
    "llvm.src"
    "llvm.polly_src"
    "openmp.src"
  )
fi
```

This is in *descending* order of versions; the `else` case here only applies to LLVM 12, not the newer versions. Here is the state after “llvmPackages_12: drop” removes it:

```bash
if [ "$VERSION_MAJOR" -ge "14" ]; then
  readonly SOURCES=(
    "llvm.monorepoSrc"
  )
else
  readonly SOURCES=(
    "llvm.src"
  )
fi
```

The `else` case here only applies to LLVM 13; after dropping LLVM 13, `[ "$VERSION_MAJOR" -gt "14" ]` is always true. “llvmPackages_13: drop” removes the conditional entirely, by dropping the loop over `${SOURCES[@]}` and inlining `llvm.monorepoSrc`.

Do you agree now that this makes sense?

The reason that it is silly in general is because we migrated LLVM 12 and 13 to use `llvm.monorepoSrc` already. So I could also split this up into a “clean up already‐obsolete stuff” commit before any of the drops, if you would prefer, but I do not think I have made an error here when mechanically cleaning up version conditionals.
