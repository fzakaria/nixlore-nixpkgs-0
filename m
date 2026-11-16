From: "assembledev" <299203145+assembledev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] deltachat-desktop: 2.65.0 -> 2.69.0
Date: Mon, 16 Nov 2026 09:49:50 +0000
Message-ID: <588947.patch.aeaa94b19f15@nixpkgs.nixlore.dev>
In-Reply-To: <588947@nixpkgs.nixlore.dev>
References: <588947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588947/commits/aeaa94b19f151ff745aa762deb295369d1108995
X-GitHub-Login: assembledev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use Electron 44 and pnpm 11 to match upstream.
Update the pinned RPC core to 2.69.0 to match the JSON-RPC client.
---
 pkgs/by-name/de/deltachat-desktop/package.nix | 22 +++++++++----------
 1 file changed, 11 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/de/deltachat-desktop/package.nix b/pkgs/by-name/de/deltachat-desktop/package.nix
index 8e2644f7340e..8cc2a4873aab 100644
--- a/pkgs/by-name/de/deltachat-desktop/package.nix
+++ b/pkgs/by-name/de/deltachat-desktop/package.nix
@@ -1,14 +1,14 @@
 {
   lib,
   copyDesktopItems,
-  electron_43,
+  electron_44,
   fetchFromGitHub,
   deltachat-rpc-server,
   makeDesktopItem,
   makeWrapper,
   nodejs,
   pkg-config,
-  pnpm_10,
+  pnpm_11,
   fetchPnpmDeps,
   pnpmConfigHook,
   python3,
@@ -21,38 +21,38 @@
 
 let
   deltachat-rpc-server' = deltachat-rpc-server.overrideAttrs rec {
-    version = "2.65.0";
+    version = "2.69.0";
     src = fetchFromGitHub {
       owner = "chatmail";
       repo = "core";
       tag = "v${version}";
-      hash = "sha256-sgMXNrJ56PVcf5quMyCu1KPEzQWlosKr3Ai11uxl/Ps=";
+      hash = "sha256-clMsgJ0Qq4SI3hXwbl0mHMd7+lir9n624DR/ThteC9A=";
     };
     cargoDeps = rustPlatform.fetchCargoVendor {
       pname = "chatmail-core";
       inherit version src;
-      hash = "sha256-iStRuwwVf6eIKuWBPbehpW//N0U+b1uc+2NRIT4LKWE=";
+      hash = "sha256-g0V81l7FQFyQloHJ3hQAp3p+2QPjbIa/zBJEarrPU4g=";
     };
   };
-  electron = electron_43;
+  electron = electron_44;
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "deltachat-desktop";
-  version = "2.65.0";
+  version = "2.69.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "deltachat";
     repo = "deltachat-desktop";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-FpNO5cE0ppZy473kxnwQsxd/M8+F4sGMKwvmtOO2HSo=";
+    hash = "sha256-dWkZgGiKr+iz8/jnY43GwW0fLeik4noX08UB+cVlq4M=";
   };
 
   pnpmDeps = fetchPnpmDeps {
     inherit (finalAttrs) pname version src;
-    pnpm = pnpm_10;
+    pnpm = pnpm_11;
     fetcherVersion = 4;
-    hash = "sha256-nZa64jBLAlLda6NZhqZyJ1jtYDwL/H3sDtjfBM6/mNM=";
+    hash = "sha256-3EV+aHZHWYL2F35YqdOEY6x54ewSJwgb7NbuPQgbI/I=";
   };
 
   strictDeps = true;
@@ -63,7 +63,7 @@ stdenv.mkDerivation (finalAttrs: {
     nodejs
     pkg-config
     pnpmConfigHook
-    pnpm_10
+    pnpm_11
     python3
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
