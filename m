From: "guylamar2006" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ath9k-htc-blobless-firmware: Clean up default.nix by removing commented code
Date: Sun, 09 Nov 2025 18:26:04 +0000
Message-ID: <460108.patch.9e525fbaf2c1@nixpkgs.nixlore.dev>
In-Reply-To: <460108@nixpkgs.nixlore.dev>
References: <460108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460108/commits/9e525fbaf2c11eee667270845bf9cd2b4a7c4602
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Remove commented-out code for badPlatforms in ath9k firmware, merged upstream in 2023.
---
 pkgs/os-specific/linux/firmware/ath9k/default.nix | 15 ++++++---------
 1 file changed, 6 insertions(+), 9 deletions(-)

diff --git a/pkgs/os-specific/linux/firmware/ath9k/default.nix b/pkgs/os-specific/linux/firmware/ath9k/default.nix
index 08569929b794..bb916e5a35f6 100644
--- a/pkgs/os-specific/linux/firmware/ath9k/default.nix
+++ b/pkgs/os-specific/linux/firmware/ath9k/default.nix
@@ -175,15 +175,12 @@ stdenv.mkDerivation (finalAttrs: {
     # release 1.4.0 vendors a GMP which uses an ancient version of
     # autotools that does not work on aarch64 or powerpc.
     # However, enableUnstable (unreleased upstream) works.
-    /*
-      # disabled until #195294 is merged
-      badPlatforms =
-        with lib.systems.inspect.patterns;
-        lib.optionals (!enableUnstable && lib.versionOlder finalAttrs.version "1.4.1") [
-          isAarch64
-          isPower64
-        ];
-    */
+    badPlatforms =
+      with lib.systems.inspect.patterns;
+      lib.optionals (!enableUnstable && lib.versionOlder finalAttrs.version "1.4.1") [
+        isAarch64
+        isPower64
+      ];
 
     sourceProvenance = [ lib.sourceTypes.fromSource ];
     homepage = "http://lists.infradead.org/mailman/listinfo/ath9k_htc_fw";
