From: "guylamar2006" <guylamar2006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] why3: migrate to by-name, use finalAttrs
Date: Tue, 05 May 2026 16:26:38 +0000
Message-ID: <493042.c4381123934@nixpkgs.nixlore.dev>
In-Reply-To: <493042@nixpkgs.nixlore.dev>
References: <493042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493042#issuecomment-4381123934
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 493042`
Commit: [`4172ed6d10275eb48be018be3b1ea7922b2ffe40`](https://github.com/NixOS/nixpkgs/commit/4172ed6d10275eb48be018be3b1ea7922b2ffe40) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4172ed6d10275eb48be018be3b1ea7922b2ffe40..pull/493042/head))
Merge: [`9a443bea9aa6c09b026ee65efac15ba7cda43039`](https://github.com/NixOS/nixpkgs/commit/9a443bea9aa6c09b026ee65efac15ba7cda43039)

Logs: https://github.com/guylamar2006/nixpkgs-review-gha/actions/runs/25386037364

---
### `x86_64-linux`

  :white_check_mark: 8 packages built:

- framac
- ocamlPackages.frama-c (ocamlPackages_latest.frama-c)
- ocamlPackages.frama-c-lannotate (ocamlPackages_latest.frama-c-lannotate)
- ocamlPackages.frama-c-luncov (ocamlPackages_latest.frama-c-luncov)
- ocamlPackages.lambdapi (ocamlPackages_latest.lambdapi)
- why3
- why3.dev
- why3find

---
### `aarch64-linux`

  :x: 1 package failed to build:

- why3find

  :white_check_mark: 7 packages built:

- framac
- ocamlPackages.frama-c (ocamlPackages_latest.frama-c)
- ocamlPackages.frama-c-lannotate (ocamlPackages_latest.frama-c-lannotate)
- ocamlPackages.frama-c-luncov (ocamlPackages_latest.frama-c-luncov)
- ocamlPackages.lambdapi (ocamlPackages_latest.lambdapi)
- why3
- why3.dev

---

Error logs: `aarch64-linux`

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
Done: 99% (939/944, 5 left) (jobs: 4)

Done: 99% (941/945, 4 left, 1 failed) (jobs: 3)

Done: 99% (943/946, 3 left, 1 failed) (jobs: 2)

Done: 99% (945/947, 2 left, 1 failed) (jobs: 1)
                                               </pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- ocamlPackages.lambdapi (ocamlPackages_latest.lambdapi)
- why3find

  :white_check_mark: 6 packages built:

- framac
- ocamlPackages.frama-c (ocamlPackages_latest.frama-c)
- ocamlPackages.frama-c-lannotate (ocamlPackages_latest.frama-c-lannotate)
- ocamlPackages.frama-c-luncov (ocamlPackages_latest.frama-c-luncov)
- why3
- why3.dev

---

Error logs: `x86_64-darwin`

why3find
<pre>--- tests/replay.t/run.t	1970-01-01 00:00:01.000000000 +0000
+++ tests/replay.t/run.t.corrected	2026-05-05 15:52:27.863924870 +0000
@@ -9,7 +9,10 @@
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
Done: 99% (943/946, 3 left) (jobs: 3)

Done: 99% (943/946, 3 left, 1 failed) (jobs: 2)

Done: 99% (945/947, 2 left, 1 failed) (jobs: 1)
                                               </pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 5 packages failed to build:

- framac
- ocamlPackages.frama-c (ocamlPackages_latest.frama-c)
- ocamlPackages.frama-c-lannotate (ocamlPackages_latest.frama-c-lannotate)
- ocamlPackages.frama-c-luncov (ocamlPackages_latest.frama-c-luncov)
- why3find

  :white_check_mark: 3 packages built:

- ocamlPackages.lambdapi (ocamlPackages_latest.lambdapi)
- why3
- why3.dev

---

Error logs: `aarch64-darwin`

framac
<pre>Done: 99% (15859/15889, 30 left) (jobs: 3)

Done: 99% (15861/15889, 28 left) (jobs: 3)

Done: 99% (15863/15889, 26 left) (jobs: 3)

Done: 99% (15865/15889, 24 left) (jobs: 3)

Done: 99% (15869/15889, 20 left) (jobs: 3)

Done: 99% (15871/15889, 18 left) (jobs: 3)

Done: 99% (15876/15889, 13 left) (jobs: 3)

Done: 99% (15883/15889, 6 left) (jobs: 1)

Done: 99% (15886/15889, 3 left) (jobs: 1)

Installing Frama-C to /nix/store/61vs7s00q2dsdc4q725f02a9zfwxaikx-frama-c-31.0
 Copying and relocating files...make: *** [share/Makefile.installation:82: install] Error 1</pre>

why3find
<pre>--- tests/replay.t/run.t	1970-01-01 00:00:01.000000000 +0000
+++ tests/replay.t/run.t.corrected	2026-05-05 15:43:06.950095874 +0000
@@ -9,7 +9,10 @@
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
Done: 99% (943/946, 3 left) (jobs: 3)

Done: 99% (943/946, 3 left, 1 failed) (jobs: 2)

Done: 99% (945/947, 2 left, 1 failed) (jobs: 1)
                                               </pre>
