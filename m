From: "t0yv0" <t0yv0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sage: sage-tests take too long to run (24+ hrs) on aarch64-darwin
Date: Fri, 31 Jul 2026 04:05:32 +0000
Message-ID: <545650.c5139142124@nixpkgs.nixlore.dev>
In-Reply-To: <545650@nixpkgs.nixlore.dev>
References: <545650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/545650#issuecomment-5139142124
X-GitHub-Login: t0yv0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AI hypotheses and fixes:
 
- ext_rep.py
  - Root cause: urlopen(file://...) on Darwin triggers _scproxy/Objective-C proxy init in a forked doctest child and aborts.
  - Fix: special-case file:// in open_extrep_url() and read the local file directly.

- singular.pyx
  - Root cause: on aarch64-darwin, singular.info was not installed because pkgs.singular disables docs there, so get_resource('i') returned None.
  - Fix: provide a docs-enabled sibling singular just for the info file and export SINGULAR_INFO_FILE in Sage’s environment.

- matrix_double_dense.pyx
  - Root cause: stable one-machine-epsilon SVD reconstruction drift on Darwin arm64; doctest tolerance was too strict.
  - Fix: relax that one doctest tolerance from 1e-15 to 3e-15.

- multi_polynomial_libsingular.pyx
  - Root cause: timing-based doctest went stale; n = 11 now finishes before the 0.5s alarm, so expected interrupts no longer happen and a later doctest gets interrupted instead.
  - Fix: raise n to 12 and update the expected final factorization output accordingly.

Tolerances and timings look reasonable. Building singular with docs seems worth looking more into. The first one is new to me but https://docs.python.org/3/library/urllib.request.html does warn about darwin safety so perhaps this is legitimate.

I'm out of time for tonight but I can dig deeper as time permits.
