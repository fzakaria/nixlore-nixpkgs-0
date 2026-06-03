From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libultrahdr: Restrict meta.platforms
Date: Wed, 03 Jun 2026 23:33:12 +0000
Message-ID: <527782.patch.5ea2b5dcf733@nixpkgs.nixlore.dev>
In-Reply-To: <527782@nixpkgs.nixlore.dev>
References: <527782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527782/commits/5ea2b5dcf7335bb7194b92810511e222b0123186
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream only allows specific target OS' and architectures. Adjust meta.platforms to reflect what upstream allows, to allow
reverse deps to use lib.meta.availableOn for deciding if they should depend on this.
---
 pkgs/by-name/li/libultrahdr/package.nix | 28 ++++++++++++++++++++++++-
 1 file changed, 27 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libultrahdr/package.nix b/pkgs/by-name/li/libultrahdr/package.nix
index 2416feb1a6ae..c3ef856b8fbf 100644
--- a/pkgs/by-name/li/libultrahdr/package.nix
+++ b/pkgs/by-name/li/libultrahdr/package.nix
@@ -102,7 +102,33 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [
       yzx9
     ];
-    platforms = lib.platforms.all;
+    # CMake script rejects non-approved platform targets
+    # https://github.com/google/libultrahdr/pull/383 would get rid of that
+    platforms =
+      let
+        # Values from the "Detect system" section in /CMakeLists.txt
+        # https://github.com/google/libultrahdr/blob/d52a0d13814ca399fc8a07e23de1d2c63f0e8404/CMakeLists.txt#L34
+        oss = [
+          "linux"
+          "windows"
+          "darwin"
+        ];
+        archs = [
+          "i686"
+          "x86_64"
+          "aarch64"
+          "armv7l"
+          "riscv64"
+          "riscv32"
+          "loongarch64"
+        ];
+      in
+      lib.lists.intersectLists lib.platforms.all (
+        lib.lists.crossLists (arch: os: "${arch}-${os}") [
+          archs
+          oss
+        ]
+      );
     license = with lib.licenses; [
       asl20
     ];
