From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/2]_ocamlPackages.ocsigen-ppx-rpc:_1.0_=E2=86=92_1.1?=
Date: Mon, 23 Feb 2026 13:26:29 +0000
Message-ID: <493321.patch.30c00aead4cc@nixpkgs.nixlore.dev>
In-Reply-To: <493321@nixpkgs.nixlore.dev>
References: <493321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493321/commits/30c00aead4ccb27925c1a8507870eee2acef171f
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/ocsigen-ppx-rpc/default.nix | 19 ++++++++++++-------
 1 file changed, 12 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/ocaml-modules/ocsigen-ppx-rpc/default.nix b/pkgs/development/ocaml-modules/ocsigen-ppx-rpc/default.nix
index 853a6a1d66a6..289c43c206fe 100644
--- a/pkgs/development/ocaml-modules/ocsigen-ppx-rpc/default.nix
+++ b/pkgs/development/ocaml-modules/ocsigen-ppx-rpc/default.nix
@@ -3,27 +3,32 @@
   buildDunePackage,
   fetchFromGitHub,
   ppxlib,
+  version ? if lib.versionAtLeast ppxlib.version "0.36.0" then "1.1" else "1.0",
 }:
 
-buildDunePackage rec {
+buildDunePackage {
   pname = "ocsigen-ppx-rpc";
-  version = "1.0";
+  inherit version;
 
   src = fetchFromGitHub {
     owner = "ocsigen";
-    repo = pname;
-    rev = version;
-    sha256 = "sha256:0qgasd89ayamgl2rfyxsipznmwa3pjllkyq9qg0g1f41h8ixpsfh";
+    repo = "ocsigen-ppx-rpc";
+    tag = version;
+    hash =
+      {
+        "1.0" = "sha256:0qgasd89ayamgl2rfyxsipznmwa3pjllkyq9qg0g1f41h8ixpsfh";
+        "1.1" = "sha256-YjRB0cem+iDnQIIQcHI6vo5crSxAGNGM65qyG3lTtkE=";
+      }
+      ."${version}";
   };
 
   propagatedBuildInputs = [ ppxlib ];
 
   meta = {
-    inherit (src.meta) homepage;
+    homepage = "https://github.com/ocsigen/ocsigen-ppx-rpc/";
     description = "Syntax for RPCs for Eliom and Ocsigen Start";
     license = lib.licenses.lgpl21Only;
     maintainers = [ lib.maintainers.vbgl ];
-    broken = lib.versionAtLeast ppxlib.version "0.36";
   };
 
 }
