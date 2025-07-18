From: "eilvelia" <eilvelia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] opam: 2.3.0 -> 2.4.1
Date: Fri, 18 Jul 2025 15:04:23 +0000
Message-ID: <426371.c3089790594@nixpkgs.nixlore.dev>
In-Reply-To: <426371@nixpkgs.nixlore.dev>
References: <426371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426371#issuecomment-3089790594
X-GitHub-Login: eilvelia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are some other errors, though not for the opam package itself:

  Log
```
error: builder for '/nix/store/wv3xlzn6zhv2bqx9n95gqv8nnrw55hcm-ocaml5.3.0-opam-core-2.4.0.drv' failed with exit code 1;
       last 25 log lines:
       >
       > configure: creating ./config.status
       > config.status: creating Makefile.config
       > config.status: creating src/ocaml-flags-configure.sexp
       > config.status: creating src/core/c-flags.sexp
       >
       > Opam will be built WITH its default built-in solver
       >
       > Executables will be installed in /nix/store/rbgdn511lqd2xk7bsyhbnlka9ijg0z43-ocaml5.3.0-opam-core-2.4.0/bin
       > Manual pages will be installed in /nix/store/rbgdn511lqd2xk7bsyhbnlka9ijg0z43-ocaml5.3.0-opam-core-2.4.0/share/man
       > Running phase: buildPhase
       > Warning: Cache directories could not be created: Permission denied; disabling
       > cache
       > Hint: Make sure the directory /homeless-shelter/.cache/dune/db/temp can be
       > created
       > File "src/core/dune", line 6, characters 72-77:
       > 6 |   (libraries   re (re_export ocamlgraph) unix sha jsonm swhid_core uutf patch)
       >                                                                             ^^^^^
       > Error: Library "patch" not found.
       > -> required by library "opam-core" in _build/default/src/core
       > -> required by _build/default/META.opam-core
       > -> required by _build/install/default/lib/opam-core/META
       > -> required by _build/default/opam-core.install
       > -> required by alias install
       >
```
(full log [here](https://github.com/eilvelia/nixpkgs-review-gha/actions/runs/16373402416/job/46267187555))
