From: "panchoh" <panchoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: fix .dir-locals.el arbitrary code execution
Date: Mon, 16 Nov 2026 13:50:30 +0000
Message-ID: <587956.c6918307037@nixpkgs.nixlore.dev>
In-Reply-To: <587956@nixpkgs.nixlore.dev>
References: <587956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587956#issuecomment-6918307037
X-GitHub-Login: panchoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 587956`
Commit: `1b9e116f4d2c34428462a2baad00d91c4f43d344`

---
### `x86_64-linux`

  ❌ 2 packages failed to build:

- meli
- why3find

  ✅ 78 packages built:

- aerc
- agdaPackages.agda2hs-base
- agdaPackages.agdarsec
- agdaPackages.cubical
- agdaPackages.agda-categories
- agdaPackages.functional-linear-algebra
- agdaPackages.generics
- agdaPackages.standard-library
- agdaPackages.standard-library-classes
- agdaPackages.standard-library-meta
- agda (agdaPackages.agda)
- agdaPackages._1lab
- cflow
- agdaPackages.agda-prelude
- cscope
- agdaPackages.cubical-mini
- easycrypt
- emacs (emacs31)
- dnsdist
- emacs-lsp-booster
- emacs-nox (emacs31-nox)
- cp2k
- afew
- auctex
- alot
- emacs-gtk (emacs31-gtk3)
- emacs-pgtk (emacs31-pgtk)
- frama-c
- haskellPackages.agda2hs
- haskellPackages.notmuch
- haskellPackages.trexio-hs
- idutils
- knot-dns
- haskellPackages.Agda
- astroid
- knot-resolver_6
- knot-resolver_5
- mozart2
- muchsync
- mujmap
- mu
- neomutt
- notifymuch
- notmuch
- notmuch-addrlookup
- notmuch-mailmover
- frama-c-gui
- ocamlPackages.frama-c-lannotate (ocamlPackages_latest.frama-c-lannotate)
- ocamlPackages.frama-c-luncov (ocamlPackages_latest.frama-c-luncov)
- emacspeak
- nam-shub-of-enki
- ocamlPackages.lambdapi (ocamlPackages_latest.lambdapi)
- ovn
- knot-resolver-manager_6
- lbdb
- python313Packages.libknot
- python313Packages.notmuch
- lieer
- ocamlPackages.frama-c (ocamlPackages_latest.frama-c)
- python313Packages.notmuch2
- python314Packages.libknot
- python314Packages.notmuch
- python314Packages.notmuch2
- python314Packages.tblite
- rtags
- tblite
- trexio
- prometheus-knot-exporter
- vpp
- why3
- xdp-tools
- python314Packages.pycflow2dot
- python313Packages.tblite
- supercollider_scel
- xtb
- pycflow2dot
- vimPlugins.notmuch-vim
- python313Packages.pycflow2dot

---

meli
<pre>thread &#x27;&lt;unnamed&gt;&#x27; (6723) panicked at melib/tests/jmap/main.rs:1425:17:
assertion `left == right` failed: Expected one Refresh Create event: []
  left: 0
 right: 1
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
Mon, 16 Nov 2026 13:03 [TRACE]: isahc::agent: handle_message; message=Close
Mon, 16 Nov 2026 13:03 [TRACE]: isahc::agent: received message from agent handle
Mon, 16 Nov 2026 13:03 [DEBUG]: isahc::agent: agent shutting down
Mon, 16 Nov 2026 13:03 [TRACE]: isahc::agent: agent thread joined cleanly

thread &#x27;test_jmap_refresh&#x27; (6715) panicked at melib/tests/jmap/main.rs:1489:10:
called `Result::unwrap()` on an `Err` value: Any { .. }

failures:
    test_jmap_refresh

test result: FAILED. 2 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.03s

error: test failed, to rerun pass `-p melib --test jmap`</pre>

why3find
<pre>@@ -9,7 +9,10 @@
   File &quot;mergesort.mlw&quot;, line 17, characters 11-16: proof failed
   Goal Mergesort.merge: ✘
     merge [VC for merge]
-  Theory mergesort.Mergesort: ✘ (4/5)
+  File &quot;mergesort.mlw&quot;, line 44, characters 11-20: proof failed
+  Goal Mergesort.mergesort: ✘
+    mergesort [VC for mergesort]
+  Theory mergesort.Mergesort: ✘ (3/5)
   Error: 1 unproved file
   Summary:
   Warning: Goal &quot;merge&quot;: tactic &#x27;split_vc&#x27; shadowed by &#x27;compute_in_goal&#x27;
Done: 99% (941/944, 3 left) (jobs: 3)

Done: 99% (942/945, 3 left, 1 failed) (jobs: 2)

Done: 99% (944/946, 2 left, 1 failed) (jobs: 1)

Done: 99% (945/947, 2 left, 1 failed) (jobs: 0)
                                               </pre>
