From: "Yernar Tursynali" <dev@zxc.sx>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] xray: add passthru.tests
Date: Tue, 07 Oct 2025 16:30:22 +0000
Message-ID: <449561.patch.1bfe179059e3@nixpkgs.nixlore.dev>
In-Reply-To: <449561@nixpkgs.nixlore.dev>
References: <449561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449561/commits/1bfe179059e3729ea6982357b235f1563c9cf452
X-GitHub-Login: merura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xr/xray/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/xr/xray/package.nix b/pkgs/by-name/xr/xray/package.nix
index 90a95f780c3f..f3bc6ba8295c 100644
--- a/pkgs/by-name/xr/xray/package.nix
+++ b/pkgs/by-name/xr/xray/package.nix
@@ -5,6 +5,7 @@
   buildGo126Module,
   makeWrapper,
   nix-update-script,
+  nixosTests,
   v2ray-rules-dat,
   assets ? [
     v2ray-rules-dat
@@ -53,6 +54,7 @@ buildGo126Module (finalAttrs: {
 
   passthru = {
     updateScript = nix-update-script { };
+    tests = nixosTests.xray;
   };
 
   meta = {
