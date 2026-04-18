From: "Antoine du Hamel" <duhamelantoine1995@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] firefly-iii,gancio,redisinsight: fix missing npm
Date: Sat, 18 Apr 2026 20:59:19 +0000
Message-ID: <511233.patch.5fcf3ad7e06f@nixpkgs.nixlore.dev>
In-Reply-To: <511233@nixpkgs.nixlore.dev>
References: <511233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511233/commits/5fcf3ad7e06f71362dfd8a8c5bfaf208dd12e04f
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/firefly-iii/package.nix  | 1 +
 pkgs/by-name/ga/gancio/package.nix       | 1 +
 pkgs/by-name/re/redisinsight/package.nix | 1 +
 3 files changed, 3 insertions(+)

diff --git a/pkgs/by-name/fi/firefly-iii/package.nix b/pkgs/by-name/fi/firefly-iii/package.nix
index af4d2d9866d3..83ca27712175 100644
--- a/pkgs/by-name/fi/firefly-iii/package.nix
+++ b/pkgs/by-name/fi/firefly-iii/package.nix
@@ -26,6 +26,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     nodejs-slim
+    nodejs-slim.npm
     nodejs-slim.python
     buildPackages.npmHooks.npmConfigHook
     php84.packages.composer
diff --git a/pkgs/by-name/ga/gancio/package.nix b/pkgs/by-name/ga/gancio/package.nix
index f8b625dfb52a..29c2fa4aaa5d 100644
--- a/pkgs/by-name/ga/gancio/package.nix
+++ b/pkgs/by-name/ga/gancio/package.nix
@@ -49,6 +49,7 @@ stdenv.mkDerivation (finalAttrs: {
     yarnBuildHook
     yarnInstallHook
     nodejs
+    nodejs.npm
     (nodejs.python.withPackages (ps: [ ps.setuptools ]))
     pkg-config
   ];
diff --git a/pkgs/by-name/re/redisinsight/package.nix b/pkgs/by-name/re/redisinsight/package.nix
index 88cba1ea6928..289b440cd865 100644
--- a/pkgs/by-name/re/redisinsight/package.nix
+++ b/pkgs/by-name/re/redisinsight/package.nix
@@ -63,6 +63,7 @@ stdenv.mkDerivation (finalAttrs: {
     copyDesktopItems
     makeWrapper
     nodejs
+    nodejs.npm
     (nodejs.python.withPackages (ps: [ ps.setuptools ]))
     pkg-config
     yarnConfigHook
