From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvm: unbreak flang flags and add GPU OpenMP offloading
Date: Tue, 06 Oct 2026 09:22:47 +0000
Message-ID: <564489.rc4193609429@nixpkgs.nixlore.dev>
In-Reply-To: <564489.rc4112147381@nixpkgs.nixlore.dev>
References: <564489@nixpkgs.nixlore.dev> <564489.rc4112147381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564489#discussion_r4193609429
X-GitHub-Login: sheepforce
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

Changed that to a single loop but not sure if that is what you've intended :)
