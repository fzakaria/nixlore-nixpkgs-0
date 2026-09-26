From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvm: unbreak flang flags and add GPU OpenMP offloading
Date: Sat, 26 Sep 2026 17:26:40 +0000
Message-ID: <564489.rc4112147381@nixpkgs.nixlore.dev>
In-Reply-To: <564489.patch.2adb5a82e40f@nixpkgs.nixlore.dev>
References: <564489@nixpkgs.nixlore.dev> <564489.patch.2adb5a82e40f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564489#discussion_r4112147381
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/add-clang-cc-cflags-before.sh b/pkgs/build-support/cc-wrapper/add-clang-cc-cflags-before.sh
> @@ -29,7 +29,22 @@ done
> [...]
>  elif [[ $0 != *cpp ]]; then
> -    extraBefore+=(-target @defaultTarget@ @machineFlags@)
> +    extraBefore+=(-target @defaultTarget@)
> +
> +    # Add machine flags.  Flang does not understand all C/C++ machine flags
> +    # (e.g. -mtls-dialect), so filter those out for the Fortran compiler.
> +    if [ "@isFlang@" != 1 ]; then
> +        for f in @machineFlags@; do

Nice to deduplicate these loops
