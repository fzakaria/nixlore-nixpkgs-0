From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rust-bindgen: compare platforms with systems.equals
Date: Wed, 09 Sep 2026 03:25:11 +0000
Message-ID: <561492.patch.e86865624d33@nixpkgs.nixlore.dev>
In-Reply-To: <561492@nixpkgs.nixlore.dev>
References: <561492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561492/commits/e86865624d338b01ae1d35e1c85a81cff581e053
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/rust/hooks/default.nix       | 2 +-
 pkgs/development/tools/rust/bindgen/default.nix | 3 ++-
 2 files changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/rust/hooks/default.nix b/pkgs/build-support/rust/hooks/default.nix
index 7c8c846e3109..d17c6c0b4a12 100644
--- a/pkgs/build-support/rust/hooks/default.nix
+++ b/pkgs/build-support/rust/hooks/default.nix
@@ -133,7 +133,7 @@
       libclang = (lib.getLib clang.cc);
       inherit clang;
       targetFlag = lib.optionalString (
-        stdenv.targetPlatform != stdenv.hostPlatform
+        !lib.systems.equals stdenv.targetPlatform stdenv.hostPlatform
       ) "--target=${stdenv.targetPlatform.config}";
     };
     meta.license = lib.licenses.mit;
diff --git a/pkgs/development/tools/rust/bindgen/default.nix b/pkgs/development/tools/rust/bindgen/default.nix
index fcd26a41c0a9..6831e156dfa7 100644
--- a/pkgs/development/tools/rust/bindgen/default.nix
+++ b/pkgs/development/tools/rust/bindgen/default.nix
@@ -2,6 +2,7 @@
   rust-bindgen-unwrapped,
   zlib,
   bash,
+  lib,
   runCommand,
   runCommandCC,
   stdenv,
@@ -9,7 +10,7 @@
 let
   clang = rust-bindgen-unwrapped.clang;
   targetFlag =
-    if stdenv.targetPlatform != stdenv.hostPlatform then
+    if (!lib.systems.equals stdenv.targetPlatform stdenv.hostPlatform) then
       "--target=${stdenv.targetPlatform.config}"
     else
       "";
