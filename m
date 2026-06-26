From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_ocamlPackages.ocsipersist:_2.0.0_=E2=86=92_2.1.0?=
Date: Fri, 26 Jun 2026 16:19:55 +0000
Message-ID: <535721.patch.b4a0f1f20169@nixpkgs.nixlore.dev>
In-Reply-To: <535721@nixpkgs.nixlore.dev>
References: <535721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535721/commits/b4a0f1f20169290fba9e62918158358bc6a90158
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit fa133b4f85eede7a4f4ec98eff0aee7081a32108)
---
 .../ocaml-modules/ocsipersist/lib.nix         | 35 +++++++------------
 1 file changed, 12 insertions(+), 23 deletions(-)

diff --git a/pkgs/development/ocaml-modules/ocsipersist/lib.nix b/pkgs/development/ocaml-modules/ocsipersist/lib.nix
index 339e1c11d0f6..d498b0e41eb2 100644
--- a/pkgs/development/ocaml-modules/ocsipersist/lib.nix
+++ b/pkgs/development/ocaml-modules/ocsipersist/lib.nix
@@ -1,41 +1,30 @@
 {
   lib,
   buildDunePackage,
-  applyPatches,
-  fetchpatch,
   fetchFromGitHub,
+  js_of_ocaml,
   lwt_ppx,
   lwt,
 }:
 
 buildDunePackage (finalAttrs: {
   pname = "ocsipersist-lib";
-  version = "2.0.0";
+  version = "2.1.0";
 
-  src = applyPatches {
+  minimalOCamlVersion = "4.13";
 
-    src = fetchFromGitHub {
-      owner = "ocsigen";
-      repo = "ocsipersist";
-      tag = finalAttrs.version;
-      hash = "sha256-7CKKwJxqxUpCMNs4xGbsMZ6Qud9AnczBStTXS+N21DU=";
-    };
-
-    patches = [
-      # Migrate to logs
-      (fetchpatch {
-        url = "https://github.com/ocsigen/ocsipersist/commit/1fc0088b4dc2226f01863dd25f8ed56528c5543d.patch";
-        hash = "sha256-WR7SW8jAAo47AIQ7UMQNF8FTXgj6FbxIqFjrLhu7wFs=";
-        excludes = [
-          "*.opam"
-          "dune-project"
-        ];
-      })
-    ];
+  src = fetchFromGitHub {
+    owner = "ocsigen";
+    repo = "ocsipersist";
+    tag = finalAttrs.version;
+    hash = "sha256-YJzfgeyNXgBXAK607ROUXUmSpMKYx63ofZaBB8dnsq4=";
   };
 
   buildInputs = [ lwt_ppx ];
-  propagatedBuildInputs = [ lwt ];
+  propagatedBuildInputs = [
+    js_of_ocaml
+    lwt
+  ];
 
   meta = {
     description = "Persistent key/value storage (for Ocsigen) - support library";
