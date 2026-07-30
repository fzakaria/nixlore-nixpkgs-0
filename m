From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 034/100] bcachefs-tools: Fetch patch to fix compile-time assertion failure on big-endian
Date: Thu, 30 Jul 2026 22:40:03 +0000
Message-ID: <547573.patch.ccdca65d82a0@nixpkgs.nixlore.dev>
In-Reply-To: <547573@nixpkgs.nixlore.dev>
References: <547573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547573/commits/ccdca65d82a0120bba72a5512eb1dbe069f73c7e
X-GitHub-Login: bartoostveen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bc/bcachefs-tools/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/bc/bcachefs-tools/package.nix b/pkgs/by-name/bc/bcachefs-tools/package.nix
index 887fe38cecdf..0c7bd211bd33 100644
--- a/pkgs/by-name/bc/bcachefs-tools/package.nix
+++ b/pkgs/by-name/bc/bcachefs-tools/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
   pkg-config,
   libuuid,
   libsodium,
@@ -45,6 +46,15 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-F1+FeAlYSqOxeWJI8vHShpXrOZqYXjNGvty/s6f6u8w=";
   };
 
+  patches = [
+    # Fix compile-time assertion failure on big-endian
+    (fetchpatch {
+      name = "0001-bcachefs-tools-debug-copy-packed-bkey-fields-before-asserting.patch";
+      url = "https://evilpiepirate.org/git/bcachefs-tools.git/patch/?id=79f119c4cd6900ab9ea27b0aa671f68300d9d38e";
+      hash = "sha256-ACrpad93wrZOXhc73otnXBNQvyoDeZSfgtwze5nKaUE=";
+    })
+  ];
+
   postPatch = ''
     substituteInPlace Makefile \
       --replace-fail "target/release/bcachefs" "target/${stdenv.hostPlatform.rust.rustcTargetSpec}/release/bcachefs"
