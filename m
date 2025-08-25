From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_ocamlPackages.multicore-magic-dscheck:_init;_oc?= =?utf-8?q?amlPackages.saturn:_0.5.0_=E2=86=92_1.0.0?=
Date: Mon, 25 Aug 2025 11:55:04 +0000
Message-ID: <435860.c3219973751@nixpkgs.nixlore.dev>
In-Reply-To: <435860@nixpkgs.nixlore.dev>
References: <435860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435860#issuecomment-3219973751
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suggest to simplify the package description and drop version `0.5.0` (hence support for OCaml 4.13):

~~~
diff --git a/pkgs/development/ocaml-modules/saturn/default.nix b/pkgs/development/ocaml-modules/saturn/default.nix
index 3e58f4193e40..b91d457c5ab6 100644
--- a/pkgs/development/ocaml-modules/saturn/default.nix
+++ b/pkgs/development/ocaml-modules/saturn/default.nix
@@ -2,54 +2,37 @@
   lib,
   fetchurl,
   ocaml,
-  version ?
-    if
-      (lib.versionAtLeast ocaml.version "4.14" && lib.versionOlder ocaml.version "5.0.0")
-      || lib.versionAtLeast ocaml.version "5.2.0"
-    then
-      "1.0.0"
-    else
-      "0.5.0",
+  version ? "1.0.0",
   buildDunePackage,
-  saturn_lockfree,
+  backoff,
   domain_shims,
   dscheck,
   mdx,
   multicore-bench,
+  multicore-magic,
   multicore-magic-dscheck,
   qcheck,
   qcheck-alcotest,
   qcheck-stm,
 }:

-let
-  param =
-    {
-      "0.5.0" = {
-        minimalOCamlVersion = "4.13";
-        sha512 = "a101f28c753826302f4aca32171a19713385c479cc576a0fcf574211f44cef6fb1a3246b025b815e3fc8c828422b28fd4c84f92c80ba78c515e2f7d03e14e19a";
-      };
-      "1.0.0" = {
-        minimalOCamlVersion = "4.14";
-        sha512 = "925104a4293326d345701e80932ace2b5d2da02ca6406271d33cd54f9e9c6583f35b060bc42c640357c98669f5bc42e8447dbd21614ae02ce5b5efaa8f04a132";
-      };
-    }
-    .${version};
-in
 buildDunePackage {
   inherit version;
-  inherit (param) minimalOCamlVersion;
+  minimalOCamlVersion = "4.14";

   pname = "saturn";

   src = fetchurl {
-    inherit (param) sha512;
     url = "https://github.com/ocaml-multicore/saturn/releases/download/${version}/saturn-${version}.tbz";
+    sha512 = "925104a4293326d345701e80932ace2b5d2da02ca6406271d33cd54f9e9c6583f35b060bc42c640357c98669f5bc42e8447dbd21614ae02ce5b5efaa8f04a132";
   };

-  propagatedBuildInputs = [ saturn_lockfree ];
+  propagatedBuildInputs = [
+    backoff
+    multicore-magic
+  ];

-  doCheck = lib.versionAtLeast ocaml.version "5.0";
+  doCheck = lib.versionAtLeast ocaml.version "5.1";
   checkInputs = [
     domain_shims
     dscheck
@@ -62,7 +45,10 @@ buildDunePackage {
   ];
   nativeCheckInputs = [ mdx.bin ];

-  meta = saturn_lockfree.meta // {
+  meta = {
     description = "Parallelism-safe data structures for multicore OCaml";
+    homepage = "https://github.com/ocaml-multicore/lockfree";
+    license = lib.licenses.isc;
+    maintainers = [ lib.maintainers.vbgl ];
   };
 }
~~~
