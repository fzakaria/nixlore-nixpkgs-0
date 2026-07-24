From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] grayjay: split off grayjay-frontend; grayjay-frontend: init
Date: Fri, 24 Jul 2026 22:53:36 +0000
Message-ID: <545422.patch.ec52d7dfe7b0@nixpkgs.nixlore.dev>
In-Reply-To: <545422@nixpkgs.nixlore.dev>
References: <545422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545422/commits/ec52d7dfe7b0200a31d8b797f0a91b3f614c24a2
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/grayjay-frontend/package.nix | 35 ++++++++++++++++++++
 pkgs/by-name/gr/grayjay/package.nix          | 23 +++----------
 2 files changed, 40 insertions(+), 18 deletions(-)
 create mode 100644 pkgs/by-name/gr/grayjay-frontend/package.nix

diff --git a/pkgs/by-name/gr/grayjay-frontend/package.nix b/pkgs/by-name/gr/grayjay-frontend/package.nix
new file mode 100644
index 000000000000..c04dc044b631
--- /dev/null
+++ b/pkgs/by-name/gr/grayjay-frontend/package.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  buildNpmPackage,
+  grayjay,
+}:
+
+buildNpmPackage {
+  pname = "${grayjay.pname}-frontend";
+
+  # nixpkgs-update: no auto update
+  inherit (grayjay) version src;
+
+  sourceRoot = "source/Grayjay.Desktop.Web";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+  npmBuildScript = "build";
+  npmDepsHash = "sha256-3yJIPkuEvkFL9Wb4y/r0yEULQbXx/wHqicFBLzOPj68=";
+
+  installPhase = ''
+    runHook preInstall
+    cp -r dist/ $out
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Grayjay frontend subpackage";
+    inherit (grayjay.meta)
+      homepage
+      license
+      maintainers
+      platforms
+      ;
+  };
+}
diff --git a/pkgs/by-name/gr/grayjay/package.nix b/pkgs/by-name/gr/grayjay/package.nix
index 9b740152f732..6b97f23b7735 100644
--- a/pkgs/by-name/gr/grayjay/package.nix
+++ b/pkgs/by-name/gr/grayjay/package.nix
@@ -2,7 +2,6 @@
   buildDotnetModule,
   fetchFromGitLab,
   dotnetCorePackages,
-  buildNpmPackage,
   lib,
   libz,
   icu,
@@ -39,6 +38,7 @@
   krb5,
   wrapGAppsHook3,
   _experimental-update-script-combinators,
+  grayjay-frontend,
 }:
 let
   version = "17";
@@ -51,26 +51,13 @@ let
     fetchSubmodules = true;
     fetchLFS = true;
   };
-  frontend = buildNpmPackage {
-    pname = "grayjay-frontend";
-    inherit version src;
-
-    sourceRoot = "source/Grayjay.Desktop.Web";
-
-    npmBuildScript = "build";
-    npmDepsHash = "sha256-3yJIPkuEvkFL9Wb4y/r0yEULQbXx/wHqicFBLzOPj68=";
-
-    installPhase = ''
-      runHook preInstall
-      cp -r dist/ $out
-      runHook postInstall
-    '';
-  };
 in
 buildDotnetModule (finalAttrs: {
   pname = "grayjay";
 
-  inherit version src frontend;
+  inherit version src;
+
+  frontend = grayjay-frontend;
 
   buildInputs = [
     openssl
@@ -135,7 +122,7 @@ buildDotnetModule (finalAttrs: {
 
   preBuild = ''
     rm -r Grayjay.ClientServer/wwwroot/web
-    cp -r ${frontend} Grayjay.ClientServer/wwwroot/web
+    cp -r ${grayjay-frontend} Grayjay.ClientServer/wwwroot/web
   '';
 
   postInstall = ''
