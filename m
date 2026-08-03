From: "jherland" <jherland@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mkl-gnulibs: a variant of mkl linked against GNU OpenMP
Date: Mon, 03 Aug 2026 12:50:22 +0000
Message-ID: <539283.c5166510645@nixpkgs.nixlore.dev>
In-Reply-To: <539283@nixpkgs.nixlore.dev>
References: <539283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539283#issuecomment-5166510645
X-GitHub-Login: jherland
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your review!

> I feel like this may belong inside the mkl package itself as an option, like `mkl.override { threading = "gnu"; }`, `{ enableGnuOpenmp = true; }` or something like that.

I considered this, but decided against it, given the narrow use case for this package (see below).

> I'd also like to have a `passthru.tests` test that verifies this packages raison d'être end-to-end.

Still working on this.

> Lastly, does `$out/lib/pkgconfig/mkl-dynamic-lp64-gomp.pc` of vanilla MKL not satisfy this use-case already?

Yes, it does, in most scenarios, as long as the `libmkl_rt.so` runtime dispatcher auto-detects the correct threading backend to use. However, our client are deploying these from a Nix build environment into a non-Nix runtime environment where they have found this auto-detection to be less reliable. Thus, this desire for an MKL variant that is hard-coded to link against GNU OpenMP. Given how this likely only applies to very specialized scenarios, combined with the way we are "dismantling" functionality from the vanilla MKL package, I assume these modifications are not welcome inside the vanilla MKL package definition...
