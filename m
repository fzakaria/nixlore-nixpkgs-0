From: =?utf-8?q?Th=C3=A9o_Zimmermann?= <theo.zimmermann@telecom-paris.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] coqPackages: add deprecation warnings for aliases
Date: Wed, 26 Aug 2026 08:19:26 +0000
Message-ID: <556669.patch.7bd926d232fb@nixpkgs.nixlore.dev>
In-Reply-To: <556669@nixpkgs.nixlore.dev>
References: <556669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556669/commits/7bd926d232fb06077155c187835a0583256ea9d2
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Follow up of PR #541797.

Assisted-by: Copilot with Claude Opus 5 and Kimi K2.7 Code
---
 doc/release-notes/rl-2611.section.md            |  2 ++
 pkgs/by-name/co/coq-kernel/package.nix          |  4 +++-
 pkgs/by-name/fr/frama-c/package.nix             |  1 -
 pkgs/by-name/sa/satallax/package.nix            |  3 ++-
 pkgs/test/coq/overrideCoqDerivation/default.nix |  4 ++--
 pkgs/top-level/aliases.nix                      | 10 ++++++++++
 pkgs/top-level/all-packages.nix                 | 16 +---------------
 7 files changed, 20 insertions(+), 20 deletions(-)

diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
index 4a5aea4bedc0..eb25152d853a 100644
--- a/doc/release-notes/rl-2611.section.md
+++ b/doc/release-notes/rl-2611.section.md
@@ -150,6 +150,8 @@
 
 - `nix-serve-ng` (and `haskellPackages.nix-serve-ng`) is now built against Lix instead of CppNix, following upstream which has switched to Lix as its supported Nix implementation.
 
+- The `coqPackages` and `coq` attributes, along with their versioned variants for Rocq ≥ 9.0, are now deprecated aliases for `rocqPackages` and `rocqPackages.coq` (the latter providing Coq compatibility binaries, use `rocq-core` if you do not need them). They still work but emit a warning. Users should migrate to `rocq-core` and `rocqPackages`. Older Coq 8.x attributes such as `coq_8_20` and `coqPackages_8_20` remain unchanged.
+
 - Linux kernel configuration has been moved out of the `linux-kernel` field of the platform structure into the kernel builders:
   - `linux-kernel.name` has been removed.
   - `linux-kernel.target` is available as the `target` parameter and passthru attribute on the kernel builders.
diff --git a/pkgs/by-name/co/coq-kernel/package.nix b/pkgs/by-name/co/coq-kernel/package.nix
index cd9966c52fd6..1b674ef7cd43 100644
--- a/pkgs/by-name/co/coq-kernel/package.nix
+++ b/pkgs/by-name/co/coq-kernel/package.nix
@@ -3,7 +3,7 @@
   callPackage,
   runCommand,
   makeWrapper,
-  coq,
+  rocqPackages,
   imagemagick,
   python312,
 }:
@@ -18,6 +18,8 @@
 # nix run --impure --expr 'with import <nixpkgs> {}; jupyter.override { definitions.coq = coq-kernel.definition; }'
 
 let
+  coq = rocqPackages.coq;
+
   # Nixpkgs master is currently on python3 >= python313. This doesn't work with
   # this package, because it depends on the "future" package, which is no longer
   # compatible with Python 3.13.
diff --git a/pkgs/by-name/fr/frama-c/package.nix b/pkgs/by-name/fr/frama-c/package.nix
index cc86c5a66bac..b117846c8438 100644
--- a/pkgs/by-name/fr/frama-c/package.nix
+++ b/pkgs/by-name/fr/frama-c/package.nix
@@ -7,7 +7,6 @@
   graphviz,
   doxygen,
   ocamlPackages,
-  coq,
   dune,
   why3,
   withWP ? true,
diff --git a/pkgs/by-name/sa/satallax/package.nix b/pkgs/by-name/sa/satallax/package.nix
index feefaaee36aa..61479f618044 100644
--- a/pkgs/by-name/sa/satallax/package.nix
+++ b/pkgs/by-name/sa/satallax/package.nix
@@ -7,10 +7,11 @@
   which,
   eprover,
   makeWrapper,
-  coq,
+  rocqPackages,
 }:
 
 let
+  coq = rocqPackages.coq;
   inherit (ocaml-ng.ocamlPackages_4_14) ocaml;
 in
 stdenv.mkDerivation (finalAttrs: {
diff --git a/pkgs/test/coq/overrideCoqDerivation/default.nix b/pkgs/test/coq/overrideCoqDerivation/default.nix
index 6b134fe09ad8..7fb320d7a79a 100644
--- a/pkgs/test/coq/overrideCoqDerivation/default.nix
+++ b/pkgs/test/coq/overrideCoqDerivation/default.nix
@@ -1,6 +1,6 @@
 {
   lib,
-  coq,
+  coq_8_20,
   mkCoqPackages,
   runCommand,
 }:
@@ -11,7 +11,7 @@ let
   # dontFilter to true here so that _all_ packages are visible in coqPackages.
   # There may be some versions of the top-level coq and coqPackages that don't
   # build QuickChick, which is what we are using for this test below.
-  coqWithAllPackages = coq // {
+  coqWithAllPackages = coq_8_20 // {
     dontFilter = true;
   };
 
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 9f3fe7f93d29..1a798495e111 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -622,6 +622,16 @@ mapAliases {
   copilot-cli = throw "'copilot-cli' was removed due to upstream end-of-life."; # Added 2026-05-11
   copilot-language-server-fhs = warnAlias "The package set `copilot-language-server-fhs` has been renamed to `copilot-language-server`." copilot-language-server; # Added 2025-09-07
   copper = throw "'copper' has been removed, as it was broken since 22.11"; # Added 2025-08-22
+  coq = warnAlias "'coq' is deprecated, use 'rocqPackages.coq' instead, or 'rocq-core' if you do not need the Coq compatibility binaries" rocqPackages.coq; # Added 2026-08-26
+  coq_9_0 = warnAlias "'coq_9_0' is deprecated, use 'rocqPackages_9_0.coq' instead, or 'rocq-core_9_0' if you do not need the Coq compatibility binaries" rocqPackages_9_0.coq; # Added 2026-08-26
+  coq_9_1 = warnAlias "'coq_9_1' is deprecated, use 'rocqPackages_9_1.coq' instead, or 'rocq-core_9_1' if you do not need the Coq compatibility binaries" rocqPackages_9_1.coq; # Added 2026-08-26
+  coq_9_2 = warnAlias "'coq_9_2' is deprecated, use 'rocqPackages_9_2.coq' instead, or 'rocq-core_9_2' if you do not need the Coq compatibility binaries" rocqPackages_9_2.coq; # Added 2026-08-26
+  coq_9_3 = warnAlias "'coq_9_3' is deprecated, use 'rocqPackages_9_3.coq' instead, or 'rocq-core_9_3' if you do not need the Coq compatibility binaries" rocqPackages_9_3.coq; # Added 2026-08-26
+  coqPackages = warnAlias "'coqPackages' is deprecated, use 'rocqPackages' instead" rocqPackages; # Added 2026-08-26
+  coqPackages_9_0 = warnAlias "'coqPackages_9_0' is deprecated, use 'rocqPackages_9_0' instead" rocqPackages_9_0; # Added 2026-08-26
+  coqPackages_9_1 = warnAlias "'coqPackages_9_1' is deprecated, use 'rocqPackages_9_1' instead" rocqPackages_9_1; # Added 2026-08-26
+  coqPackages_9_2 = warnAlias "'coqPackages_9_2' is deprecated, use 'rocqPackages_9_2' instead" rocqPackages_9_2; # Added 2026-08-26
+  coqPackages_9_3 = warnAlias "'coqPackages_9_3' is deprecated, use 'rocqPackages_9_3' instead" rocqPackages_9_3; # Added 2026-08-26
   cordless = throw "'cordless' has been removed due to being archived upstream. Consider using 'discordo' instead."; # Added 2025-06-07
   coreboot-configurator = throw "'coreboot-configurator' has been removed because it was discontinued.  All settings are now found in BIOS."; # Added 2026-07-28
   corepack_20 = nodejs_20;
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f362ba3a480c..07fa48430d7c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3088,7 +3088,7 @@ with pkgs;
     ocamlPackages = ocaml-ng.ocamlPackages_4_14;
   };
 
-  inherit (coqPackages_9_2) compcert;
+  inherit (rocqPackages_9_2) compcert;
 
   corretto11 = javaPackages.compiler.corretto11;
   corretto17 = javaPackages.compiler.corretto17;
@@ -10083,20 +10083,6 @@ with pkgs;
     rocq-core
     ;
 
-  inherit (rocqPackages) coq;
-
-  # Deprecated aliases
-
-  coqPackages = rocqPackages;
-  coqPackages_9_0 = rocqPackages_9_0;
-  coq_9_0 = rocqPackages_9_0.coq;
-  coqPackages_9_1 = rocqPackages_9_1;
-  coq_9_1 = rocqPackages_9_1.coq;
-  coqPackages_9_2 = rocqPackages_9_2;
-  coq_9_2 = rocqPackages_9_2.coq;
-  coqPackages_9_3 = rocqPackages_9_3;
-  coq_9_3 = rocqPackages_9_3.coq;
-
   inherit
     (callPackage ./coq-packages.nix {
       inherit (ocaml-ng)
