From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] ncps: add update script
Date: Sun, 15 Feb 2026 13:45:28 +0000
Message-ID: <490669.patch.48a4d43c3aad@nixpkgs.nixlore.dev>
In-Reply-To: <490669@nixpkgs.nixlore.dev>
References: <490669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490669/commits/48a4d43c3aadaf9cbdc5d1c3ff84d566b6147917
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nc/ncps/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/nc/ncps/package.nix b/pkgs/by-name/nc/ncps/package.nix
index 3b4ca8918f1f..4b44ae3ff073 100644
--- a/pkgs/by-name/nc/ncps/package.nix
+++ b/pkgs/by-name/nc/ncps/package.nix
@@ -13,6 +13,7 @@
   python3,
   redis,
   writeShellScriptBin,
+  nix-update-script,
 }:
 
 let
@@ -94,6 +95,10 @@ let
       source $src/nix/packages/ncps/pre-check-redis.sh
     '';
 
+    passthru = {
+      updateScript = nix-update-script { };
+    };
+
     meta = {
       description = "Nix binary cache proxy service";
       homepage = "https://github.com/kalbasit/ncps";
