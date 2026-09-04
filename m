From: "FrameAutomata" <FrameAutomata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trealla: 2.106.1 -> 3.9.39
Date: Fri, 04 Sep 2026 21:12:02 +0000
Message-ID: <559932.r5117890813@nixpkgs.nixlore.dev>
In-Reply-To: <559932@nixpkgs.nixlore.dev>
References: <559932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559932#pullrequestreview-5117890813
X-GitHub-Login: FrameAutomata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

##### Reviewed points

- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package builds on x86_64-linux
- [x] executables tested on x86_64-linux
- [ ] any change of upstream are verified *(see Comments — upstream publishes no release notes)*
- [ ] the motives for any special packaging choices are documented *(see Possible improvements)*
- [x] all depending packages build
- [ ] patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed *(N/A — no patches)*
- [ ] patches that are remotely available are fetched rather than vendored *(N/A — no patches)*

##### Tested

x86_64-linux, from a local build of the PR branch, run under
`systemd-run --user -p PrivateNetwork=yes -p ProtectHome=yes -p PrivateTmp=yes`:
```
$ tpl --version
Trealla Prolog (c) Infradig 2020, v3.9.39

$ tpl -g "use_module(library(clpz)), #>(X,3), #<(X,7), indomain(X), write(x=X), nl, halt"
x=4

$ tpl -g "use_module(library(lists)), msort([pear,apple,fig,apple],S), write(S), nl, halt"
[apple,apple,fig,pear]

$ tpl -g 'assertz(fact(a)), assertz(fact(b)), assertz(fact(c)), retract(fact(b)),
          findall(X, fact(X), L), write(L), nl, halt'
[a,c]
```
Version matches, library modules load, constraint solving over `library(clpz)`
gives the right answer, and the dynamic database behaves. Upstream's own suite
also runs in `checkPhase` (`doCheck = !valgrind.meta.broken`).

Not exercised: FFI, OpenSSL and sockets (the sandbox had no network), embedding
against the newly installed `trealla.h`/`libtrealla.a`, threads at runtime,
darwin, and the REPL.

##### Possible improvements

Both are one-line comments and neither is blocking.

1. **`env.LC_ALL` deserves a note saying the test suite needs it.** Upstream's
   tests read non-ASCII input — `tests/sundry/not_a_character.pl:85` has
   `check(read_accented, read_one, 'héllo')` with `read_accented ok` in the
   expected output — and `doCheck = !valgrind.meta.broken` runs that suite
   during the build. Without the reason recorded, the next person to touch this
   file has no way to know the line is load-bearing.

2. **The `postInstall` deletion deserves a note saying what it removes and
   why.** Upstream's `install` target does `cp -r library $(DESTDIR)$(LIBDIR)/`
   (`GNUmakefile:664`), which copies the in-tree build artifacts along with the
   `.pl` modules. The deletion is what keeps them out: the built output has 49
   `.pl` files and zero `.c`/`.d`/`.o` under `share/trealla/library`.

##### Comments

**The install rewrite is worth calling out as more than a modernization.** With
`PREFIX=$(out)` and upstream's own `install` target, the output goes from
`bin` alone to `bin include lib share`, and the compiled-in library path now
resolves inside the store:
```
$ grep -a -o -E '[/A-Za-z0-9._-]*share/trealla[^ ]*|/usr/local[^ ]*' result/bin/tpl | sort -u
/nix/store/...-trealla-3.9.39/share/trealla/library
```
On 2.99.1 in the channel that same string is `/usr/local/share/trealla/library`,
and the output contains `bin` and nothing else. To be clear, 2.99.1 is not
broken by this — the library modules are embedded into the binary via `xxd`, so
`use_module` works there too. The gain is that the installed output is now
complete (headers, `libtrealla.a`, the man page and the 49 `.pl` modules) and no
longer carries a `/usr/local` path that does not exist on NixOS.

The other two makefile changes check out against upstream at this tag. The
`THREADS=1` -> `NOTHREADS=1` inversion matches `GNUmakefile:225`, where
`ifndef NOTHREADS` adds `-DUSE_THREADS=1 -pthread` — so threads are on unless
disabled, the opposite of the old flag's assumption. Dropping the
`GIT_VERSION := -> ?=` substitution is safe because `GNUmakefile:61` assigns it
with `:=` and a variable set on make's command line overrides an assignment in
the makefile; `tpl --version` reporting `v3.9.39` confirms it.

**On verifying upstream: there is nothing to read.** `v3.9.39` and every
neighbouring tag from `v3.9.35` to `v3.9.40` ship an empty release body, and
`v2.106.1...v3.9.39` is 754 commits across 300 files. There is no changelog to
check this bump against, so what actually covers it is upstream's test suite
running in `checkPhase`. Worth noting the version ordering is correct despite
appearances: `builtins.compareVersions "3.9.39" "2.106.1"` is `1`.

Not worth acting on, but for the record: upstream tagged `v3.9.40` a few hours
after `v3.9.39`, and cut six releases over two days. At that cadence chasing the
newest tag is not useful — and the `nix-update-script` this PR adds is the
right answer to it anyway.

Build check run on my [nixpkgs-review-gha](https://github.com/FrameAutomata/nixpkgs-review-gha)
fork: https://github.com/FrameAutomata/nixpkgs-review-gha/actions/runs/33889725343

Parts of this comment were drafted with an AI assistant (Claude) and checked by me.
