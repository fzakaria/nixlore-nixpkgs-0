From: "Hannes Graf" <misterhannes@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gradient: frontend to top for rebuild
Date: Tue, 27 Oct 2026 23:06:23 +0000
Message-ID: <579838.patch.f386480ca7f3@nixpkgs.nixlore.dev>
In-Reply-To: <579838@nixpkgs.nixlore.dev>
References: <579838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579838/commits/f386480ca7f3cda9d007210d95240866b1469911
X-GitHub-Login: caldetas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../gradient/default.nix                      |  2 +-
 .../by-name/gr/gradient-frontend/frontend.nix | 72 +++++++++++++++++++
 pkgs/by-name/gr/gradient-frontend/package.nix |  9 +++
 pkgs/by-name/gr/gradient/package.nix          |  1 -
 4 files changed, 82 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/gr/gradient-frontend/frontend.nix
 create mode 100644 pkgs/by-name/gr/gradient-frontend/package.nix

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
diff --git a/pkgs/by-name/gr/gradient-frontend/frontend.nix b/pkgs/by-name/gr/gradient-frontend/frontend.nix
new file mode 100644
index 000000000000..cb384ffc72da
--- /dev/null
+++ b/pkgs/by-name/gr/gradient-frontend/frontend.nix
@@ -0,0 +1,72 @@
+{
+  dart-sass,
+  fetchPnpmDeps,
+  gradient,
+  lib,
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
+    fetcherVersion = 4;
+    hash = "sha256-DGMN9LXsEmPoZzw5PsIG+YTkDzlHu76f4bfm4SGeTAw=";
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
+      ;
+
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/by-name/gr/gradient-frontend/package.nix b/pkgs/by-name/gr/gradient-frontend/package.nix
new file mode 100644
index 000000000000..1aef299f4007
--- /dev/null
+++ b/pkgs/by-name/gr/gradient-frontend/package.nix
@@ -0,0 +1,9 @@
+# pkgs/by-name/gr/gradient-frontend/package.nix
+{
+  callPackage,
+  gradient,
+}:
+
+callPackage ./frontend.nix {
+  inherit gradient;
+}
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
 
