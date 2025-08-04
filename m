From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.jsont: flags to turn off optional dependencies
Date: Mon, 04 Aug 2025 09:58:50 +0000
Message-ID: <430874.patch.b74bc4b8c30d@nixpkgs.nixlore.dev>
In-Reply-To: <430874@nixpkgs.nixlore.dev>
References: <430874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430874/commits/b74bc4b8c30d3bf4029f52a1d9b87aa71378608a
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/jsont/default.nix           | 27 ++++++++++++-------
 1 file changed, 18 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/ocaml-modules/jsont/default.nix b/pkgs/development/ocaml-modules/jsont/default.nix
index 816d33329d09..70a88865a76d 100644
--- a/pkgs/development/ocaml-modules/jsont/default.nix
+++ b/pkgs/development/ocaml-modules/jsont/default.nix
@@ -1,9 +1,13 @@
 {
   lib,
   fetchzip,
+  topkg,
   buildTopkgPackage,
+  withBrr ? true,
   brr,
+  withBytesrw ? true,
   bytesrw,
+  withCmdliner ? true,
   cmdliner,
 }:
 
@@ -18,17 +22,22 @@ buildTopkgPackage rec {
     hash = "sha256-dXHl+bLuIrlrQ5Np37+uVuETFBb3j8XeDVEK9izoQFk=";
   };
 
-  # docs say these dependendencies are optional, but buildTopkgPackage doesn’t
-  # handle missing dependencies
+  buildInputs = lib.optional withCmdliner cmdliner;
 
-  buildInputs = [
-    cmdliner
-  ];
+  propagatedBuildInputs = lib.optional withBrr brr ++ lib.optional withBytesrw bytesrw;
 
-  propagatedBuildInputs = [
-    brr
-    bytesrw
-  ];
+  buildPhase = "${topkg.run} build ${
+    lib.escapeShellArgs [
+      "--with-brr"
+      (lib.boolToString withBrr)
+
+      "--with-bytesrw"
+      (lib.boolToString withBytesrw)
+
+      "--with-cmdliner"
+      (lib.boolToString withCmdliner)
+    ]
+  }";
 
   meta = {
     description = "Declarative JSON data manipulation";
