From: "DavHau" <hsngrmpf+github@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tests.top-level: add test for appendOverlays preserving splicing
Date: Thu, 19 Mar 2026 13:56:58 +0000
Message-ID: <501313.patch.514529545bab@nixpkgs.nixlore.dev>
In-Reply-To: <501313@nixpkgs.nixlore.dev>
References: <501313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501313/commits/514529545bab291d6351935baeb409355c608207
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ensures that appendOverlays with an empty list returns spliced
packages, so that cross-compilation in NixOS modules works correctly.
---
 pkgs/test/top-level/default.nix | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/pkgs/test/top-level/default.nix b/pkgs/test/top-level/default.nix
index e713b617f8dd..3946b363b764 100644
--- a/pkgs/test/top-level/default.nix
+++ b/pkgs/test/top-level/default.nix
@@ -64,4 +64,22 @@ lib.recurseIntoAttrs {
     assert lib.all (p: p.stdenv.buildPlatform == p.stdenv.hostPlatform) pkgsLocal;
     assert lib.all (p: p.stdenv.buildPlatform != p.stdenv.hostPlatform) pkgsCross;
     pkgs.emptyFile;
+
+  # appendOverlays must preserve splicing so that cross-compilation
+  # works in NixOS modules (which go through appendOverlays via nixpkgs.nix).
+  appendOverlaysPreservesSplicing =
+    let
+      cross = nixpkgsFun {
+        localSystem = {
+          system = "x86_64-linux";
+        };
+        crossSystem = {
+          system = "aarch64-linux";
+        };
+      };
+      appended = cross.appendOverlays [ ];
+    in
+    assert cross.makeWrapper ? __spliced;
+    assert appended.makeWrapper ? __spliced;
+    pkgs.emptyFile;
 }
