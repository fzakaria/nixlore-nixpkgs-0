From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkl-gnulibs: use libmkl_gf_lp64.so.2, not libmkl_intel_lp64.so.2
Date: Wed, 23 Sep 2026 10:46:13 +0000
Message-ID: <566136.rc4081574284@nixpkgs.nixlore.dev>
In-Reply-To: <566136.patch.76ce413cbfa4@nixpkgs.nixlore.dev>
References: <566136@nixpkgs.nixlore.dev> <566136.patch.76ce413cbfa4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566136#discussion_r4081574284
X-GitHub-Login: kilyanni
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

(nit) this comment is becoming quite long, maybe this could be a bit more concise?
