From: "Alex Epelde" <alex@epelde.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] forgejo{,-lts}: fix tests with Go 1.27
Date: Thu, 05 Nov 2026 21:48:09 +0000
Message-ID: <583796.patch.be76fcb823f4@nixpkgs.nixlore.dev>
In-Reply-To: <583796@nixpkgs.nixlore.dev>
References: <583796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583796/commits/be76fcb823f481dd3512bcf3b54456494f8c8bde
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/forgejo/generic.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/by-name/fo/forgejo/generic.nix b/pkgs/by-name/fo/forgejo/generic.nix
index d78e9a63d383..a18a36eb63b8 100644
--- a/pkgs/by-name/fo/forgejo/generic.nix
+++ b/pkgs/by-name/fo/forgejo/generic.nix
@@ -26,6 +26,7 @@
   runCommand,
   stdenv,
   fetchFromCodeberg,
+  fetchpatch,
   buildNpmPackage,
   writableTmpDirAsHomeHook,
 }:
@@ -83,7 +84,18 @@ buildGoModule rec {
 
   patches = [
     ./static-root-path.patch
+
+    (fetchpatch {
+      name = "go_1_27.patch";
+      url = "https://codeberg.org/forgejo/forgejo/commit/cb7b3bacd473302856f44db440f334e5bc4ff3c2.patch";
+      includes = [
+        "modules/avatar/hash_test.go"
+        "modules/packages/alpine/metadata_test.go"
+      ];
+      hash = "sha256-orSzsV7ophjmTC8EHjRgGanXNnGt07YazofLnIuqmcc=";
+    })
   ];
+
   postPatch = ''
     substituteInPlace modules/setting/server.go --subst-var data
   '';
