From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_2/2]_ocamlPackages.saturn:_0.5.0_=E2=86=92_1.0.0?=
Date: Fri, 22 Aug 2025 11:43:50 +0000
Message-ID: <435860.patch.5c6fe92d4cbf@nixpkgs.nixlore.dev>
In-Reply-To: <435860@nixpkgs.nixlore.dev>
References: <435860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435860/commits/5c6fe92d4cbf49c5a453ae33854fb67cbc716407
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems versions have diverged from saturn_lockfree
---
 .../ocaml-modules/saturn/default.nix          | 34 +++++++++++++++----
 1 file changed, 27 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/ocaml-modules/saturn/default.nix b/pkgs/development/ocaml-modules/saturn/default.nix
index 85eb26776707..afd2dd6018c6 100644
--- a/pkgs/development/ocaml-modules/saturn/default.nix
+++ b/pkgs/development/ocaml-modules/saturn/default.nix
@@ -1,35 +1,55 @@
 {
   lib,
-  buildDunePackage,
+  fetchurl,
   ocaml,
-  saturn_lockfree,
+  version ? "1.0.0",
+  buildDunePackage,
+  backoff,
   domain_shims,
   dscheck,
+  mdx,
   multicore-bench,
+  multicore-magic,
+  multicore-magic-dscheck,
   qcheck,
   qcheck-alcotest,
   qcheck-stm,
 }:
 
 buildDunePackage {
+  inherit version;
+
   pname = "saturn";
 
-  inherit (saturn_lockfree) src version;
+  minimalOCamlVersion = "4.14";
 
-  propagatedBuildInputs = [ saturn_lockfree ];
+  src = fetchurl {
+    url = "https://github.com/ocaml-multicore/saturn/releases/download/${version}/saturn-${version}.tbz";
+    sha512 = "925104a4293326d345701e80932ace2b5d2da02ca6406271d33cd54f9e9c6583f35b060bc42c640357c98669f5bc42e8447dbd21614ae02ce5b5efaa8f04a132";
+  };
 
-  doCheck = lib.versionAtLeast ocaml.version "5.0";
+  propagatedBuildInputs = [
+    backoff
+    multicore-magic
+  ];
+
+  doCheck = lib.versionAtLeast ocaml.version "5.2";
   checkInputs = [
     domain_shims
     dscheck
+    mdx
     multicore-bench
+    multicore-magic-dscheck
     qcheck
     qcheck-alcotest
     qcheck-stm
   ];
+  nativeCheckInputs = [ mdx.bin ];
 
-  meta = saturn_lockfree.meta // {
+  meta = {
     description = "Parallelism-safe data structures for multicore OCaml";
+    homepage = "https://github.com/ocaml-multicore/lockfree";
+    license = lib.licenses.isc;
+    maintainers = [ lib.maintainers.vbgl ];
   };
-
 }
