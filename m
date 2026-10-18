From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 078/100] sqlite: Make test failures actually fail the build
Date: Sun, 18 Oct 2026 05:21:06 +0000
Message-ID: <575490.patch.782b6624423f@nixpkgs.nixlore.dev>
In-Reply-To: <575490@nixpkgs.nixlore.dev>
References: <575490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575490/commits/782b6624423fd4afb3c1b10c5f123f4b55745e64
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0dc32d7e3b67ba09ad5f12996cccc2f664f23235)
---
 pkgs/development/libraries/sqlite/default.nix | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/sqlite/default.nix b/pkgs/development/libraries/sqlite/default.nix
index fbbfd62fb62d..4550143e14aa 100644
--- a/pkgs/development/libraries/sqlite/default.nix
+++ b/pkgs/development/libraries/sqlite/default.nix
@@ -60,7 +60,18 @@ stdenv.mkDerivation rec {
     tcl
   ];
 
-  patches = lib.optionals (stdenv.buildPlatform != stdenv.hostPlatform) [
+  patches = [
+    # Make test failures actually fail the build
+    (fetchpatch {
+      name = "0001-sqlite-testrunner-communicate-test-failure-to-make.patch";
+      url = "https://github.com/sqlite/sqlite/commit/4e4962f6b303688412746b54200ff5402c047aee.patch";
+      includes = [
+        "test/testrunner.tcl"
+      ];
+      hash = "sha256-DLV2ML2zzjd1nEVScDF1sFDdZm1CrOWt5M10rRwXYCY=";
+    })
+  ]
+  ++ lib.optionals (stdenv.buildPlatform != stdenv.hostPlatform) [
     # Add a missing `-DBUILD_sqlite` to one place in the makefile
     #
     # TODO(@Ericson2314): drop once a release contains it, and (before that)
