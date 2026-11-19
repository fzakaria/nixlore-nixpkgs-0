From: "Anders Kaseorg" <andersk@mit.edu>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_zulip:_5.13.2_=E2=86=92_5.14.2?=
Date: Thu, 19 Nov 2026 17:15:25 +0000
Message-ID: <590525.patch.0f7a070754fa@nixpkgs.nixlore.dev>
In-Reply-To: <590525@nixpkgs.nixlore.dev>
References: <590525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590525/commits/0f7a070754fa7b5d945809a438a9f8d1b754fab2
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anders Kaseorg <andersk@mit.edu>
(cherry picked from commit 71590c12b36573bd22ab53381972cb14f41f882c)
---
 pkgs/by-name/zu/zulip/package.nix | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/zu/zulip/package.nix b/pkgs/by-name/zu/zulip/package.nix
index 8ac5545f098c..cc3ae0452e6e 100644
--- a/pkgs/by-name/zu/zulip/package.nix
+++ b/pkgs/by-name/zu/zulip/package.nix
@@ -7,25 +7,25 @@
   pnpm_12,
   pnpmConfigHook,
   python3,
-  electron_44,
+  electron_45,
   makeDesktopItem,
   makeBinaryWrapper,
   copyDesktopItems,
 }:
 
 let
-  electron = electron_44;
+  electron = electron_45;
   pnpm = pnpm_12;
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "zulip";
-  version = "5.13.2";
+  version = "5.14.2";
 
   src = fetchFromGitHub {
     owner = "zulip";
     repo = "zulip-desktop";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-QFKyslnO+C64ursHyFWFbBzOqFHFXwiavDNfA13eJww=";
+    hash = "sha256-RyYRwD3bx+ZnVhFscf5fK8D0K8TQ+QnbtiZ8CUZiH50=";
   };
 
   __structuredAttrs = true;
@@ -34,8 +34,8 @@ stdenv.mkDerivation (finalAttrs: {
   pnpmDeps = fetchPnpmDeps {
     inherit (finalAttrs) pname version src;
     inherit pnpm;
-    fetcherVersion = 4;
-    hash = "sha256-7F1mRrNgU9Ki7yfkz46LXgw10bY5roJP12oo4wSg91s=";
+    fetcherVersion = 5;
+    hash = "sha256-7U26LEHueQzNURp8sQuHwzc7zHD0mNXMCxPTeMf0s4Y=";
   };
 
   nativeBuildInputs = [
@@ -76,7 +76,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   desktopItems = [
     (makeDesktopItem {
-      name = "zulip";
+      name = "org.zulip.Zulip";
       exec = "zulip %U";
       icon = "zulip";
       desktopName = "Zulip";
@@ -86,7 +86,7 @@ stdenv.mkDerivation (finalAttrs: {
         "Network"
         "InstantMessaging"
       ];
-      startupWMClass = "Zulip";
+      startupWMClass = "org.zulip.Zulip";
       terminal = false;
     })
   ];
