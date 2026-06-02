From: "JeanCASPAR" <JeanCASPAR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Refactor rocq coq findlib
Date: Tue, 02 Jun 2026 20:04:27 +0000
Message-ID: <527251.c4606570342@nixpkgs.nixlore.dev>
In-Reply-To: <527251@nixpkgs.nixlore.dev>
References: <527251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527251#issuecomment-4606570342
X-GitHub-Login: JeanCASPAR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It took me a lot of time, but I finally managed to run `nixpkgs-review` to test all dependencies of coq/rocq without my computer crashing. It successfully built 132 packages, including:
* compcert
* satallax
* every `coq` from version 8.7 to 9.2, and every `rocq-core` from 9.0 to 9.2
* a lot of `coqPackages`, I don't know if there are all of them but I think so, there were at least `mathcomp`, `metarocq`, and vscoq/rocq
* every `rocqPackages`

However, 9 packages failed to build :
* `frama-c` and consorts (`ocamlPackages.frama-c`, `ocamlPackages.frama-c-lannotate`, `ocamlPackages.frama-c-luncov`, `ivette`)
* `why3`, `why3.dev`, `why3find`
* `ocamlPackages.lambdapi`

They all failed to build because why3 failed to build due to conflicting packages :
```
       Last 11 log lines:
       > Conflicting ocaml packages detected
       > findlib: [WARNING] Package bytes has multiple definitions in /nix/store/958icpbam2rfj9nvcrva79kdr3w3njv8-ocaml4.14.3-findlib-1.9.8/lib/ocaml/4.14.3/site-lib/bytes/META, /nix/store/86gwqxlr7ybs7gn2jl2zmr3xczizd9ip-ocaml5.4.1-findlib-1.9.8/lib/ocaml/5.4.1/site-lib/bytes/META
       > findlib: [WARNING] Package findlib has multiple definitions in /nix/store/958icpbam2rfj9nvcrva79kdr3w3njv8-ocaml4.14.3-findlib-1.9.8/lib/ocaml/4.14.3/site-lib/findlib/META, /nix/store/86gwqxlr7ybs7gn2jl2zmr3xczizd9ip-ocaml5.4.1-findlib-1.9.8/lib/ocaml/5.4.1/site-lib/findlib/META
       > findlib: [WARNING] Package str has multiple definitions in /nix/store/958icpbam2rfj9nvcrva79kdr3w3njv8-ocaml4.14.3-findlib-1.9.8/lib/ocaml/4.14.3/site-lib/str/META, /nix/store/ryj2xb3cla5jvx41pxlk8vqm0z93g5cs-ocaml-5.4.1/lib/ocaml/str/META
       > findlib: [WARNING] Package unix has multiple definitions in /nix/store/958icpbam2rfj9nvcrva79kdr3w3njv8-ocaml4.14.3-findlib-1.9.8/lib/ocaml/4.14.3/site-lib/unix/META, /nix/store/ryj2xb3cla5jvx41pxlk8vqm0z93g5cs-ocaml-5.4.1/lib/ocaml/unix/META
       > findlib: [WARNING] Package threads has multiple definitions in /nix/store/958icpbam2rfj9nvcrva79kdr3w3njv8-ocaml4.14.3-findlib-1.9.8/lib/ocaml/4.14.3/site-lib/threads/META, /nix/store/ryj2xb3cla5jvx41pxlk8vqm0z93g5cs-ocaml-5.4.1/lib/ocaml/threads/META
       > findlib: [WARNING] Package stdlib has multiple definitions in /nix/store/958icpbam2rfj9nvcrva79kdr3w3njv8-ocaml4.14.3-findlib-1.9.8/lib/ocaml/4.14.3/site-lib/stdlib/META, /nix/store/ryj2xb3cla5jvx41pxlk8vqm0z93g5cs-ocaml-5.4.1/lib/ocaml/stdlib/META
       > findlib: [WARNING] Package dynlink has multiple definitions in /nix/store/958icpbam2rfj9nvcrva79kdr3w3njv8-ocaml4.14.3-findlib-1.9.8/lib/ocaml/4.14.3/site-lib/dynlink/META, /nix/store/ryj2xb3cla5jvx41pxlk8vqm0z93g5cs-ocaml-5.4.1/lib/ocaml/dynlink/META
       > findlib: [WARNING] Package ocamldoc has multiple definitions in /nix/store/958icpbam2rfj9nvcrva79kdr3w3njv8-ocaml4.14.3-findlib-1.9.8/lib/ocaml/4.14.3/site-lib/ocamldoc/META, /nix/store/ryj2xb3cla5jvx41pxlk8vqm0z93g5cs-ocaml-5.4.1/lib/ocaml/ocamldoc/META
       > findlib: [WARNING] Package compiler-libs has multiple definitions in /nix/store/958icpbam2rfj9nvcrva79kdr3w3njv8-ocaml4.14.3-findlib-1.9.8/lib/ocaml/4.14.3/site-lib/compiler-libs/META, /nix/store/ryj2xb3cla5jvx41pxlk8vqm0z93g5cs-ocaml-5.4.1/lib/ocaml/compiler-libs/META
       > Set dontDetectOcamlConflicts to true to disable this check.
```
I tried building why3 with `dontDetectOcamlConflicts` set to true, but I don't really know what are the consequences. It still failed to build, because now `camlzip` and `menhirLib` are not found anymore. I guess that having two versions of findlib, one for the current ocaml version and one for rocq, does in fact pose a problem. Does someone has an idea about what to do to solve that problem ?
