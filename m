From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stdenv: run pre/post hooks automatically
Date: Tue, 20 Oct 2026 21:32:25 +0000
Message-ID: <570194.c6301962146@nixpkgs.nixlore.dev>
In-Reply-To: <570194@nixpkgs.nixlore.dev>
References: <570194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570194#issuecomment-6301962146
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > This broke at least `nixosTests.doas` in `staging` as:
> > ```
> >        > /nix/store/bccff05djx1p77x1gldbcai31wdfdkcb-bootstrap-stage2-stdenv-linux/setup: line 281: ../localedata/SUPPORTED: No such file or directory
> >        For full logs, run:
> >          nix log /nix/store/b3iwcggw8y44a4wgs3r6zvkybfsjb01c-glibc-2.44-57-source-unsecvars.drv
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
> > It happens because `nixos/modules/security/wrappers/default.nix` overrides `installPhase`, but on `postInstall`:
> > ```
> >       unsecvars = lib.overrideDerivation (pkgs.srcOnly pkgs.glibc) (
> >         { name, ... }:
> >         {
> >           name = "${name}-unsecvars";
> >           installPhase = ''
> >             mkdir $out
> >             cp sysdeps/generic/unsecvars.h $out
> >           '';
> >         }
> >       );
> > ```
> 
> So you are saying that it should add `postInstall = "";`, right?

Yeah, or restructure derivation to explicitly reuse only unpack phase from `glibc`. Or add another output to `glibc` and just use the output there.
