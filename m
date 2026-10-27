From: "Dennis Wuitz" <dennish@wuitz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gradient-frontend: init at 2.0.1
Date: Tue, 27 Oct 2026 12:32:03 +0000
Message-ID: <579641.patch.c61851ca7326@nixpkgs.nixlore.dev>
In-Reply-To: <579641@nixpkgs.nixlore.dev>
References: <579641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579641/commits/c61851ca7326033455efb27c2f04fd7eaf39d9ab
X-GitHub-Login: DerDennisOP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../gradient/default.nix                      |  2 +-
 pkgs/by-name/gr/gradient-frontend/package.nix | 70 ++++++++++++++++++
 pkgs/by-name/gr/gradient/frontend.nix         | 72 -------------------
 pkgs/by-name/gr/gradient/package.nix          |  1 -
 4 files changed, 71 insertions(+), 74 deletions(-)
 create mode 100644 pkgs/by-name/gr/gradient-frontend/package.nix
 delete mode 100644 pkgs/by-name/gr/gradient/frontend.nix

diff --git a/nixos/modules/services/continuous-integration/gradient/default.nix b/nixos/modules/services/continuous-integration/gradient/default.nix
index af8f06b49194..48b99a78e5a4 100644
--- a/nixos/modules/services/continuous-integration/gradient/default.nix
+++ b/nixos/modules/services/continuous-integration/gradient/default.nix
@@ -159,7 +159,7 @@ in
 
     packages = {
       server = lib.mkPackageOption pkgs "gradient" { };
-      frontend = lib.mkPackageOption pkgs [ "gradient" "frontend" ] { };
+      frontend = lib.mkPackageOption pkgs "gradient-frontend" { };
     };
 
     domain = lib.mkOption {
diff --git a/pkgs/by-name/gr/gradient-frontend/package.nix b/pkgs/by-name/gr/gradient-frontend/package.nix
new file mode 100644
index 000000000000..dd46bcad50f2
--- /dev/null
+++ b/pkgs/by-name/gr/gradient-frontend/package.nix
@@ -0,0 +1,70 @@
+{
+  dart-sass,
+  fetchPnpmDeps,
+  gradient,
+  nodejs,
+  pnpm,
+  pnpmConfigHook,
+  stdenv,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "gradient-frontend";
+  inherit (gradient) version src;
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  sourceRoot = "${finalAttrs.src.name}/frontend";
+
+  pnpmDeps = fetchPnpmDeps {
+    inherit pnpm;
+    inherit (finalAttrs)
+      pname
+      version
+      src
+      sourceRoot
+      ;
+
+    fetcherVersion = 5;
+    hash = "sha256-J/j5Zm3UnokQG4vk3+vHCWVviizABkYoq1BwBDM4rr8=";
+  };
+
+  nativeBuildInputs = [
+    dart-sass
+    nodejs
+    pnpm
+    pnpmConfigHook
+  ];
+
+  buildPhase = ''
+    runHook preBuild
+
+    echo "exports.compilerCommand = ['dart-sass'];" > \
+      node_modules/.pnpm/sass-embedded@*/node_modules/sass-embedded/dist/lib/src/compiler-path.js
+
+    pnpm run build
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/share/gradient-frontend
+    cp -rL dist/gradient-frontend/browser/* $out/share/gradient-frontend/
+    install -Dm444 dist/gradient-frontend/3rdpartylicenses.txt \
+      $out/share/doc/gradient-frontend/3rdpartylicenses.txt
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Nix-CI for Teams (web frontend)";
+    inherit (gradient.meta)
+      homepage
+      changelog
+      license
+      maintainers
+      platforms
+      ;
+  };
+})
diff --git a/pkgs/by-name/gr/gradient/frontend.nix b/pkgs/by-name/gr/gradient/frontend.nix
deleted file mode 100644
index cb384ffc72da..000000000000
--- a/pkgs/by-name/gr/gradient/frontend.nix
+++ /dev/null
@@ -1,72 +0,0 @@
-{
-  dart-sass,
-  fetchPnpmDeps,
-  gradient,
-  lib,
-  nodejs,
-  pnpm,
-  pnpmConfigHook,
-  stdenv,
-}:
-stdenv.mkDerivation (finalAttrs: {
-  pname = "gradient-frontend";
-  inherit (gradient) version src;
-  __structuredAttrs = true;
-  strictDeps = true;
-
-  sourceRoot = "${finalAttrs.src.name}/frontend";
-
-  pnpmDeps = fetchPnpmDeps {
-    inherit pnpm;
-    inherit (finalAttrs)
-      pname
-      version
-      src
-      sourceRoot
-      ;
-
-    fetcherVersion = 4;
-    hash = "sha256-DGMN9LXsEmPoZzw5PsIG+YTkDzlHu76f4bfm4SGeTAw=";
-  };
-
-  nativeBuildInputs = [
-    dart-sass
-    nodejs
-    pnpm
-    pnpmConfigHook
-  ];
-
-  buildPhase = ''
-    runHook preBuild
-
-    echo "exports.compilerCommand = ['dart-sass'];" > \
-      node_modules/.pnpm/sass-embedded@*/node_modules/sass-embedded/dist/lib/src/compiler-path.js
-
-    pnpm run build
-
-    runHook postBuild
-  '';
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/share/gradient-frontend
-    cp -rL dist/gradient-frontend/browser/* $out/share/gradient-frontend/
-    install -Dm444 dist/gradient-frontend/3rdpartylicenses.txt \
-      $out/share/doc/gradient-frontend/3rdpartylicenses.txt
-
-    runHook postInstall
-  '';
-
-  meta = {
-    description = "Nix-CI for Teams (web frontend)";
-    inherit (gradient.meta)
-      homepage
-      changelog
-      license
-      maintainers
-      ;
-
-    platforms = lib.platforms.unix;
-  };
-})
diff --git a/pkgs/by-name/gr/gradient/package.nix b/pkgs/by-name/gr/gradient/package.nix
index 92aeb6240872..8a7769f042d4 100644
--- a/pkgs/by-name/gr/gradient/package.nix
+++ b/pkgs/by-name/gr/gradient/package.nix
@@ -95,7 +95,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
 
   passthru = {
-    frontend = callPackage ./frontend.nix { gradient = finalAttrs.finalPackage; };
     nix = callPackage ./nix.nix { inherit (finalAttrs) src; };
   };
 
