From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_ocamlPackages.melange:_5.1_=E2=86=92_6.0.0?=
Date: Mon, 10 Nov 2025 20:54:07 +0000
Message-ID: <460473.patch.f02dc88b9184@nixpkgs.nixlore.dev>
In-Reply-To: <460473@nixpkgs.nixlore.dev>
References: <460473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460473/commits/f02dc88b918401e78a8fde819e0c7434b37f7ccf
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/ocaml/melange/default.nix           | 20 ++++++++-----------
 1 file changed, 8 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/tools/ocaml/melange/default.nix b/pkgs/development/tools/ocaml/melange/default.nix
index b399fbe6f6d6..8352e41011f1 100644
--- a/pkgs/development/tools/ocaml/melange/default.nix
+++ b/pkgs/development/tools/ocaml/melange/default.nix
@@ -4,7 +4,6 @@
   cppo,
   dune-build-info,
   fetchurl,
-  fetchpatch,
   jq,
   lib,
   makeWrapper,
@@ -22,10 +21,15 @@
 let
   pname = "melange";
   versionHash =
-    if lib.versionAtLeast ocaml.version "5.3" then
+    if lib.versionAtLeast ocaml.version "5.4" then
       {
-        version = "5.1.0-53";
-        hash = "sha256-96rDDzul/v+Dc+IWTNtbOKWUV8rf7HS1ZMK2LQNcpKk=";
+        version = "6.0.0-54";
+        hash = "sha256-689OK37ObYhopfcaJ3AmkScGC4lCu3ZOTEM6N+Npvzs=";
+      }
+    else if lib.versionAtLeast ocaml.version "5.3" then
+      {
+        version = "6.0.0-53";
+        hash = "sha256-jPTQvV095BPB4EDepwGJTZ9sB/60VTO4YJTj2wI39jc=";
       }
     else if lib.versionAtLeast ocaml.version "5.2" then
       {
@@ -55,14 +59,6 @@ buildDunePackage {
     url = "https://github.com/melange-re/${pname}/releases/download/${version}/${pname}-${version}.tbz";
     inherit hash;
   };
-  patches = lib.optional (lib.versionAtLeast ppxlib.version "0.36") (fetchpatch {
-    url = "https://patch-diff.githubusercontent.com/raw/melange-re/melange/pull/1352.patch";
-    hash = "sha256-PMf66nB743nzW4/xblHjNZFv1BS8xC9maD+eCDDUWAY=";
-    excludes = [
-      "*.opam"
-      "*.template"
-    ];
-  });
   nativeBuildInputs = [
     cppo
     makeWrapper
