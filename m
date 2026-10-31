From: "Yernar Tursynali" <dev@zxc.sx>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] xray: add passthru.tests
Date: Sat, 31 Oct 2026 09:13:05 +0000
Message-ID: <581315.patch.07d19e81e510@nixpkgs.nixlore.dev>
In-Reply-To: <581315@nixpkgs.nixlore.dev>
References: <581315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581315/commits/07d19e81e5102ec322f33d765442bf47e5406abf
X-GitHub-Login: merura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xr/xray/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/xr/xray/package.nix b/pkgs/by-name/xr/xray/package.nix
index 898fbeefa3af..97e41bb6aa2e 100644
--- a/pkgs/by-name/xr/xray/package.nix
+++ b/pkgs/by-name/xr/xray/package.nix
@@ -5,6 +5,7 @@
   buildGo127Module,
   makeWrapper,
   nix-update-script,
+  nixosTests,
   xray-rules-dat,
   assets ? [
     xray-rules-dat
@@ -62,6 +63,7 @@ buildGo127Module (finalAttrs: {
 
   passthru = {
     updateScript = nix-update-script { };
+    tests = nixosTests.xray;
   };
 
   meta = {
