From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] ncps: reference existing NixOS tests
Date: Sun, 15 Feb 2026 13:45:32 +0000
Message-ID: <490669.patch.fba69cbec539@nixpkgs.nixlore.dev>
In-Reply-To: <490669@nixpkgs.nixlore.dev>
References: <490669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490669/commits/fba69cbec5393f188b7c2b4cf3e5802a9858c29b
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nc/ncps/package.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/by-name/nc/ncps/package.nix b/pkgs/by-name/nc/ncps/package.nix
index c258b2dcb0e3..99734c0b3bb3 100644
--- a/pkgs/by-name/nc/ncps/package.nix
+++ b/pkgs/by-name/nc/ncps/package.nix
@@ -13,6 +13,7 @@
   python3,
   redis,
   writeShellScriptBin,
+  nixosTests,
   nix-update-script,
 }:
 
@@ -96,6 +97,16 @@ buildGoModule (finalAttrs: {
       subPackages = [ "." ];
     };
 
+    tests = {
+      inherit (nixosTests)
+        ncps
+        ncps-custom-sqlite-directory
+        ncps-custom-storage-local
+        ncps-ha-pg
+        ncps-ha-pg-redis
+        ;
+    };
+
     updateScript = nix-update-script { };
   };
 
