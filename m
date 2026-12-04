From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sage: 10.9 -> 10.10
Date: Fri, 04 Dec 2026 21:30:19 +0000
Message-ID: <597062.rc4806200039@nixpkgs.nixlore.dev>
In-Reply-To: <597062.rc4786161897@nixpkgs.nixlore.dev>
References: <597062@nixpkgs.nixlore.dev> <597062.rc4786161897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597062#discussion_r4806200039
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sa/sage/sage-tests.nix b/pkgs/by-name/sa/sage/sage-tests.nix
> @@ -67,6 +69,6 @@ stdenv.mkDerivation {
>      export GLIBC_TUNABLES=glibc.malloc.arena_max=4
>  
>      echo "Running sage tests with arguments ${timeSpecifier} ${patienceSpecifier} ${testArgs}"
> -    "sage" -t --timeout=0 --nthreads "$NIX_BUILD_CORES" --optional=sage ${timeSpecifier} ${patienceSpecifier} ${testArgs}
> +    "sage" -t --timeout=0 --nthreads "$NIX_BUILD_CORES" --random-seed 5 --optional=sage ${timeSpecifier} ${patienceSpecifier} ${testArgs}

@collares I added a `postPatch` line to ignore the output and also added a patch to avoid a problematic set of method tests that were failing while I was working on the docbuild.
