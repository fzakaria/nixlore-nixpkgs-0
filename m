From: "Pui Yong Qing" <puiyongqing@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] vesktop: 1.5.8 -> 1.6.0
Date: Sun, 09 Nov 2025 23:59:32 +0000
Message-ID: <460198.patch.9db1b8e6678a@nixpkgs.nixlore.dev>
In-Reply-To: <460198@nixpkgs.nixlore.dev>
References: <460198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460198/commits/9db1b8e6678aa83f6537472e86b1d617d0359615
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 8107431e9b0c7ffeee2f96cc4316318a1a434629)
---
 .../by-name/ve/vesktop/disable_update_checking.patch | 12 ------------
 pkgs/by-name/ve/vesktop/package.nix                  |  7 +++----
 2 files changed, 3 insertions(+), 16 deletions(-)
 delete mode 100644 pkgs/by-name/ve/vesktop/disable_update_checking.patch

diff --git a/pkgs/by-name/ve/vesktop/disable_update_checking.patch b/pkgs/by-name/ve/vesktop/disable_update_checking.patch
deleted file mode 100644
index 2fcc1fc24be7..000000000000
--- a/pkgs/by-name/ve/vesktop/disable_update_checking.patch
+++ /dev/null
@@ -1,12 +0,0 @@
-diff --git a/src/main/index.ts b/src/main/index.ts
-index 37fd471..d0a9e56 100644
---- a/src/main/index.ts
-+++ b/src/main/index.ts
-@@ -18,7 +18,6 @@ import { Settings, State } from "./settings";
- import { isDeckGameMode } from "./utils/steamOS";
-
- if (!IS_DEV) {
--    autoUpdater.checkForUpdatesAndNotify();
- }
-
- console.log("Vesktop v" + app.getVersion());
diff --git a/pkgs/by-name/ve/vesktop/package.nix b/pkgs/by-name/ve/vesktop/package.nix
index 2555add4a42f..d230d55e1cb2 100644
--- a/pkgs/by-name/ve/vesktop/package.nix
+++ b/pkgs/by-name/ve/vesktop/package.nix
@@ -24,13 +24,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "vesktop";
-  version = "1.5.8";
+  version = "1.6.0";
 
   src = fetchFromGitHub {
     owner = "Vencord";
     repo = "Vesktop";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-9wYIg1TGcntUMMp6SqYrgDRl3P41eeOqt76OMjSAi5M=";
+    hash = "sha256-kzJsSjaTH6HtBfhEtX4NLJS96zgYr0/Us6H0tDJvb9A=";
   };
 
   pnpmDeps = pnpm_10.fetchDeps {
@@ -41,7 +41,7 @@ stdenv.mkDerivation (finalAttrs: {
       patches
       ;
     fetcherVersion = 2;
-    hash = "sha256-rJzXbIQUxCImTqeH8EsGiyGNGoHYUqoekoa+VXpob5Y=";
+    hash = "sha256-Vn+Imarp1OTPfe/PoMgFHU5eWnye5Oa+qoGZaTxOUmU=";
   };
 
   nativeBuildInputs = [
@@ -69,7 +69,6 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   patches = [
-    ./disable_update_checking.patch
     ./fix_read_only_settings.patch
   ]
   ++ lib.optional withSystemVencord (
