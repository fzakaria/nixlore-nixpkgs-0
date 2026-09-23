From: "jherland" <jherland@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkl-gnulibs: use libmkl_gf_lp64.so.2, not libmkl_intel_lp64.so.2
Date: Wed, 23 Sep 2026 10:57:00 +0000
Message-ID: <566136.rc4081657918@nixpkgs.nixlore.dev>
In-Reply-To: <566136.rc4081574284@nixpkgs.nixlore.dev>
References: <566136@nixpkgs.nixlore.dev> <566136.rc4081574284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566136#discussion_r4081657918
X-GitHub-Login: jherland
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mk/mkl-gnulibs/package.nix b/pkgs/by-name/mk/mkl-gnulibs/package.nix
> @@ -33,18 +33,27 @@ mkl.overrideAttrs (
> [...]
> +      # We must use the "gf" (GNU Fortran) LP64 layer here, not "intel": MKL
> +      # ships two ABI-incompatible variants of functions that return complex
> +      # scalars (e.g. cdotc/zdotc) - libmkl_intel_lp64.so uses the Intel
> +      # Fortran convention (return via registers), while gfortran-compiled
> +      # consumers (like scipy) expect the GNU Fortran convention (return via
> +      # hidden pointer argument). Using libmkl_intel_lp64.so here caused
> +      # segfaults in gfortran-compiled callers of complex-valued BLAS
> +      # functions.

Agreed. Moved the relevant part into the overall problem description further up, and removed unnecessary detail from here (still visible in the commit message, though).
