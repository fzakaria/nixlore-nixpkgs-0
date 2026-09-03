From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_2/2]_ocamlPackages.jsont:_0.3.0_=E2=86=92_0.4.0?=
Date: Thu, 03 Sep 2026 03:22:06 +0000
Message-ID: <559361.patch.670d6caa529b@nixpkgs.nixlore.dev>
In-Reply-To: <559361@nixpkgs.nixlore.dev>
References: <559361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559361/commits/670d6caa529b99c8be5894491823d736c7a90b35
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/jsont/default.nix           | 37 ++++++++++++-------
 1 file changed, 24 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/ocaml-modules/jsont/default.nix b/pkgs/development/ocaml-modules/jsont/default.nix
index b4ebf6925ba1..94aacbc11f9f 100644
--- a/pkgs/development/ocaml-modules/jsont/default.nix
+++ b/pkgs/development/ocaml-modules/jsont/default.nix
@@ -1,6 +1,7 @@
 {
   lib,
   fetchzip,
+  ocaml,
   topkg,
   buildTopkgPackage,
   withBrr ? true,
@@ -9,35 +10,45 @@
   bytesrw,
   withCmdliner ? true,
   cmdliner,
+  withTypegist ? lib.versionAtLeast ocaml.version "5.5",
+  typegist,
 }:
 
 buildTopkgPackage rec {
   pname = "jsont";
-  version = "0.3.0";
+  version = "0.4.0";
 
   minimalOCamlVersion = "4.14.0";
 
   src = fetchzip {
     url = "https://erratique.ch/software/jsont/releases/jsont-${version}.tbz";
-    hash = "sha256-Gojblihb+So/0KpQHbIWuE33Ir2a4w5DdY+F3S9+qBk=";
+    hash = "sha256-2L7YaPXn4PzGl/3XwuwvpQTr4aiS85Hm1HNofuaK7DY=";
   };
 
   buildInputs = lib.optional withCmdliner cmdliner;
 
-  propagatedBuildInputs = lib.optional withBrr brr ++ lib.optional withBytesrw bytesrw;
+  propagatedBuildInputs =
+    lib.optional withBrr brr ++ lib.optional withBytesrw bytesrw ++ lib.optional withTypegist typegist;
 
-  buildPhase = "${topkg.run} build ${
-    lib.escapeShellArgs [
-      "--with-brr"
-      (lib.boolToString withBrr)
+  buildPhase = ''
+    runHook preBuild
+    ${topkg.run} build ${
+      lib.escapeShellArgs [
+        "--with-brr"
+        (lib.boolToString withBrr)
 
-      "--with-bytesrw"
-      (lib.boolToString withBytesrw)
+        "--with-bytesrw"
+        (lib.boolToString withBytesrw)
 
-      "--with-cmdliner"
-      (lib.boolToString withCmdliner)
-    ]
-  }";
+        "--with-cmdliner"
+        (lib.boolToString withCmdliner)
+
+        "--with-typegist"
+        (lib.boolToString withTypegist)
+      ]
+    }
+    runHook postBuild
+  '';
 
   meta = {
     description = "Declarative JSON data manipulation";
