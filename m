From: "sh0uv1" <mirantuten@yandex.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] zennotes-desktop: 2.39.0 -> 2.43.0
Date: Wed, 02 Sep 2026 19:04:45 +0000
Message-ID: <559246.patch.6103565a54c7@nixpkgs.nixlore.dev>
In-Reply-To: <559246@nixpkgs.nixlore.dev>
References: <559246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559246/commits/6103565a54c72b4ef53b8524a5e2a13e23c68461
X-GitHub-Login: ShowhyT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix build with electron-vite, allow users to get information about
latest version
---
 pkgs/by-name/ze/zennotes-desktop/package.nix | 21 +++++++++++++++++---
 1 file changed, 18 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ze/zennotes-desktop/package.nix b/pkgs/by-name/ze/zennotes-desktop/package.nix
index fb92121b1ce9..4766d5841ef2 100644
--- a/pkgs/by-name/ze/zennotes-desktop/package.nix
+++ b/pkgs/by-name/ze/zennotes-desktop/package.nix
@@ -13,14 +13,14 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "zennotes-desktop";
-  version = "2.39.0";
-  npmDepsHash = "sha256-AawgTAl0goPI3mkIyHEuV7E4AYR33HNL6bFwqN+yASo=";
+  version = "2.43.0";
+  npmDepsHash = "sha256-SsxRUc8DBRaa0reoVso329hFCidXS/5wPjX3GwBXgQs=";
 
   src = fetchFromGitHub {
     owner = "ZenNotes";
     repo = "zennotes";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-H+cD9Qhgg8BGTXBHI28WZPP40Gk+dMzCnbm2sK8kxqM=";
+    hash = "sha256-PPJ94IvHIKBjmEsqHWqhBkMxeuG9FmeSjcUSA/Dw3nQ=";
   };
 
   npmWorkspace = "apps/desktop";
@@ -35,6 +35,21 @@ buildNpmPackage (finalAttrs: {
     copyDesktopItems
   ];
 
+  preBuild = ''
+    # fixes error node_modules/.bin/electron-vite: /usr/bin/env: bad interpreter: No such file or directory
+    patchShebangs apps/desktop/node_modules/electron-vite
+  '';
+
+  configurePhase = ''
+    runHook preConfigure
+
+    # Allow getting information about latest releases
+    substituteInPlace apps/desktop/src/main/updater.ts \
+    --replace-fail "let managedInstall = false" "let managedInstall = true"
+
+    runHook postConfigure
+  '';
+
   installPhase = ''
     runHook preInstall
 
