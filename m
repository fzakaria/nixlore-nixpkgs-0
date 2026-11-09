From: "tree-sapii" <144389458+tree-sapii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] bitwarden-desktop: 2026.8.0 -> 2026.9.0
Date: Mon, 09 Nov 2026 09:32:12 +0000
Message-ID: <585335.patch.11f4efdf1f9e@nixpkgs.nixlore.dev>
In-Reply-To: <585335@nixpkgs.nixlore.dev>
References: <585335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585335/commits/11f4efdf1f9e42c0f98cfdda5a2a3c258c3910b1
X-GitHub-Login: axodentally
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 316a50dfdb048e681812d1daf66a589ceee0359a)
---
 .../electron-builder-package-lock.patch              | 12 ------------
 pkgs/by-name/bi/bitwarden-desktop/package.nix        |  9 ++++-----
 2 files changed, 4 insertions(+), 17 deletions(-)
 delete mode 100644 pkgs/by-name/bi/bitwarden-desktop/electron-builder-package-lock.patch

diff --git a/pkgs/by-name/bi/bitwarden-desktop/electron-builder-package-lock.patch b/pkgs/by-name/bi/bitwarden-desktop/electron-builder-package-lock.patch
deleted file mode 100644
index d0e75a1f7068..000000000000
--- a/pkgs/by-name/bi/bitwarden-desktop/electron-builder-package-lock.patch
+++ /dev/null
@@ -1,12 +0,0 @@
-diff --git a/apps/desktop/webpack.base.js b/apps/desktop/webpack.base.js
-index c9da84cd2e..3738bac27e 100644
---- a/apps/desktop/webpack.base.js
-+++ b/apps/desktop/webpack.base.js
-@@ -110,6 +110,7 @@ module.exports.buildConfig = function buildConfig(params) {
-       new CopyWebpackPlugin({
-         patterns: [
-           path.resolve(__dirname, "src/package.json"),
-+          path.resolve(__dirname, "src/package-lock.json"),
-           { from: path.resolve(__dirname, "src/images"), to: "images" },
-           { from: path.resolve(__dirname, "src/locales"), to: "locales" },
-         ],
diff --git a/pkgs/by-name/bi/bitwarden-desktop/package.nix b/pkgs/by-name/bi/bitwarden-desktop/package.nix
index 66ca78445e55..77a98f2c4f40 100644
--- a/pkgs/by-name/bi/bitwarden-desktop/package.nix
+++ b/pkgs/by-name/bi/bitwarden-desktop/package.nix
@@ -26,17 +26,16 @@ let
 in
 buildNpmPackage (finalAttrs: {
   pname = "bitwarden-desktop";
-  version = "2026.8.0";
+  version = "2026.9.0";
 
   src = fetchFromGitHub {
     owner = "bitwarden";
     repo = "clients";
     tag = "desktop-v${finalAttrs.version}";
-    hash = "sha256-6rtOJfSTJuxFR7ahTdjGKnes6qV+WS/5bIfx+dkgT7o=";
+    hash = "sha256-mEWZuJ/AU3EKX4pskYMY+cd48nLvP0VCXucfPcod9tI=";
   };
 
   patches = [
-    ./electron-builder-package-lock.patch
     ./dont-auto-setup-biometrics.patch
 
     # ensures `app.getPath("exe")` returns our wrapper, not ${electron}/bin/electron
@@ -74,7 +73,7 @@ buildNpmPackage (finalAttrs: {
 
   npmWorkspace = "apps/desktop";
   npmDepsFetcherVersion = 2;
-  npmDepsHash = "sha256-5i6/TlqBhPLv00tN0sxFA/iRQ8QRyUxhCqYkhVBLz3w=";
+  npmDepsHash = "sha256-6sFt+415Valu8ZhoHb4maACGY5o3YurTMNn9fqnGVl4=";
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs)
@@ -84,7 +83,7 @@ buildNpmPackage (finalAttrs: {
       cargoRoot
       patches
       ;
-    hash = "sha256-OtdwNqZzoMt47O353IKr7FA7DF/tN0MYNK6Eg6skez8=";
+    hash = "sha256-v9XueWkzL/J0owdsvujtmhyrxvkCFUXzYpJCiotXBMM=";
   };
   cargoRoot = "apps/desktop/desktop_native";
 
