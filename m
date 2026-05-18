From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ldap-manager: 1.1.4 -> 1.4.1
Date: Mon, 18 May 2026 14:35:17 +0000
Message-ID: <521605.patch.276e50d73398@nixpkgs.nixlore.dev>
In-Reply-To: <521605@nixpkgs.nixlore.dev>
References: <521605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521605/commits/276e50d733984c31016704829abba358979e4862
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ld/ldap-manager/package.nix | 68 +++---------------------
 1 file changed, 6 insertions(+), 62 deletions(-)

diff --git a/pkgs/by-name/ld/ldap-manager/package.nix b/pkgs/by-name/ld/ldap-manager/package.nix
index f79f1b6a6afd..8884ce731d8a 100644
--- a/pkgs/by-name/ld/ldap-manager/package.nix
+++ b/pkgs/by-name/ld/ldap-manager/package.nix
@@ -2,90 +2,34 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
-  fetchpatch,
-  stdenvNoCC,
-  nodejs,
-  pnpm_10,
   templ,
-  pnpmConfigHook,
-  fetchPnpmDeps,
   versionCheckHook,
   nix-update-script,
 }:
 
-let
-  version = "1.1.4";
+buildGoModule (finalAttrs: {
+  pname = "ldap-manager";
+  version = "1.4.1";
 
   src = fetchFromGitHub {
     owner = "netresearch";
     repo = "ldap-manager";
-    tag = "v${version}";
-    hash = "sha256-G4UUgjTbRmVmbLvSv95kwhqnTUCygW8plkdYFGcHBqE=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-wq/VZ+F/m13YQjJfCoN+UgaeAazWup2JINJ3I9KM3d0=";
   };
 
-  frontend = stdenvNoCC.mkDerivation {
-    pname = "ldap-manager-frontend";
-    inherit version src;
-
-    nativeBuildInputs = [
-      nodejs
-      pnpmConfigHook
-      pnpm_10
-    ];
-
-    pnpmDeps = fetchPnpmDeps {
-      pname = "ldap-manager";
-      inherit version src;
-      pnpm = pnpm_10;
-      fetcherVersion = 3;
-      hash = "sha256-XFdKb43NxslB60GEDIBbKFYRClq0SeUqPwA81SAZaug=";
-    };
-
-    buildPhase = ''
-      runHook preBuild
-
-      pnpm css:build
-
-      runHook postBuild
-    '';
-
-    installPhase = ''
-      runHook preInstall
-
-      mkdir -p $out
-      cp -r internal/web/static $out/static
-
-      runHook postInstall
-    '';
-  };
-in
-
-buildGoModule (finalAttrs: {
-  pname = "ldap-manager";
-  inherit version src;
-
-  vendorHash = "sha256-ekgnjhO9GAml/A8pf9Hj6lseYJkvvf87f7tiwWixyKU=";
+  vendorHash = "sha256-sE8XGlQg6FLDfgYdioa5i5Gv8LyQo16p0oIaiyMOzZ4=";
 
   nativeBuildInputs = [
     templ
   ];
 
-  patches = [
-    # Add --version support
-    # https://github.com/netresearch/ldap-manager/pull/462
-    (fetchpatch {
-      url = "https://github.com/netresearch/ldap-manager/pull/462.patch";
-      hash = "sha256-OykLep7uGZ79/lqOC4KNnSThCqQsmDo6vDqaoWVX3XI=";
-    })
-  ];
-
   excludedPackages = [
     "internal/e2e"
     "internal/integration"
   ];
 
   preBuild = ''
-    cp -r ${frontend}/static/* internal/web/static/
     templ generate
   '';
 
