From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 010/100] zvbi: disable tests on musl
Date: Thu, 26 Mar 2026 03:02:39 +0000
Message-ID: <503577.patch.ad64bdfc3171@nixpkgs.nixlore.dev>
In-Reply-To: <503577@nixpkgs.nixlore.dev>
References: <503577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503577/commits/ad64bdfc3171cc9030adb9d53548da65c7580592
X-GitHub-Login: xBLACKICEx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes: 576488560054 ("zvbi: enable doCheck")
---
 pkgs/by-name/zv/zvbi/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/zv/zvbi/package.nix b/pkgs/by-name/zv/zvbi/package.nix
index 6652fb1b4f0b..8307fdba361d 100644
--- a/pkgs/by-name/zv/zvbi/package.nix
+++ b/pkgs/by-name/zv/zvbi/package.nix
@@ -49,7 +49,12 @@ stdenv.mkDerivation (finalAttrs: {
 
   enableParallelBuilding = true;
 
-  doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform && !stdenv.hostPlatform.isDarwin;
+  doCheck =
+    stdenv.buildPlatform.canExecute stdenv.hostPlatform
+    && !stdenv.hostPlatform.isDarwin
+    &&
+      # musl does not support TZDIR, used by the tzdata setup hook.
+      !stdenv.hostPlatform.isMusl;
 
   passthru = {
     tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
