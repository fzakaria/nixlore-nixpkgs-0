From: "Yernar Tursynali" <dev@zxc.sx>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] xray: add passthru.tests
Date: Tue, 10 Nov 2026 16:39:12 +0000
Message-ID: <586236.patch.c0d3cf58fd58@nixpkgs.nixlore.dev>
In-Reply-To: <586236@nixpkgs.nixlore.dev>
References: <586236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586236/commits/c0d3cf58fd5812f880a24b627d1d5b367761767f
X-GitHub-Login: yet-another-merura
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
