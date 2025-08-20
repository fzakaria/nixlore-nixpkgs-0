From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 005/100] libseccomp: Apply patch to fix test failures on big-endian architectures
Date: Wed, 20 Aug 2025 18:38:24 +0000
Message-ID: <435351.patch.7747ba0fdba4@nixpkgs.nixlore.dev>
In-Reply-To: <435351@nixpkgs.nixlore.dev>
References: <435351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435351/commits/7747ba0fdba45c199cc8a792b3dd15fadfcbfb8b
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libseccomp/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/li/libseccomp/package.nix b/pkgs/by-name/li/libseccomp/package.nix
index f3721858b2da..e9f723f85bf0 100644
--- a/pkgs/by-name/li/libseccomp/package.nix
+++ b/pkgs/by-name/li/libseccomp/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchurl,
+  fetchpatch,
   getopt,
   util-linuxMinimal,
   which,
@@ -20,6 +21,14 @@ stdenv.mkDerivation rec {
   };
 
   patches = [
+    # Remove when version > 2.6.0
+    # Fixes test failures on big-endian archs
+    (fetchpatch {
+      name = "0001-libseccomp-remove-fuzzer-from-test-62-sim-arch_transactions.patch";
+      url = "https://github.com/seccomp/libseccomp/commit/2f0f3b0e9121720108431c5d054164016f476230.patch";
+      hash = "sha256-AKAQyALJlLgxnS23OEoqfyDswp0kU2vmja5ohgvFojw=";
+    })
+
     ./oob-read.patch
   ];
 
