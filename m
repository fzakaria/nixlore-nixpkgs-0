From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] macaulay2: init at 1.25.11
Date: Sat, 09 May 2026 05:22:39 +0000
Message-ID: <514876.rc3212525576@nixpkgs.nixlore.dev>
In-Reply-To: <514876.rc3211064886@nixpkgs.nixlore.dev>
References: <514876@nixpkgs.nixlore.dev> <514876.rc3211064886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514876#discussion_r3212525576
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/macaulay2/package.nix b/pkgs/by-name/ma/macaulay2/package.nix
> @@ -0,0 +1,248 @@
> [...]
> +    msolve
> +    nauty
> +    normaliz
> +    pkg-config
> +    python3
> +    texinfo
> +    topcom
> +    which

> > ### `_4ti2`, `cohomcalg`, `csdp`, `gfan`, `lrs`, `msolve`, `nauty`, `normaliz`, `topcom` -> :/
> > It's a bit annoying that these provide binaries needed only at runtime but the configure script wants them to be in `$PATH`. I tried adding
> > ```
> >   configureFlagsArray = [
> >     "--with-unbuilt-programs=4ti2 cohomcalg csdp gfan lrslib msolve nauty topcom"
> >   ];
> > ```
> > 
> > 
> >     
> >       
> >     
> > 
> >       
> >     
> > 
> >     
> >   
> > but even then it still decides it needs to build `cddlib` ([via `gfan`](https://github.com/Macaulay2/M2/blob/release-1.25.11/M2/configure.ac#L1016)), and `normaliz`, since it is not supported by the `--with-unbuilt-programs` flag.
> 
> Actually, these _are_ needed in `$PATH` when building the documentation from source are they not? (Or we can try [wrapping the `M2` binary in the staging area somehow...](https://github.com/NixOS/nixpkgs/pull/251814/changes#diff-e51c1adcdc829656b035c61edf5816cee04ed6a7eff36346236c5b1b9014ed2fR130))
> 
> And as noted in the linked prior art we would also need some libraries in `$LD_LIBRARY_PATH` to build the docs for e.g. `ForeignInterface.m2`.

Yes, because the documentation runs examples, which, for all the packages involving these inputs, call their respective programs.  It's maybe not by-the-book clean code, but does it really hurt to have these in `nativeBuildInputs` at least to keep the configure script happy?
