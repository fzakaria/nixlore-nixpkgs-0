From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] ente-desktop: make compatible with structuredAttrs and avoid version drift with wasm-bindgen-cli
Date: Sat, 29 Aug 2026 19:22:07 +0000
Message-ID: <557792.patch.3f8437882da4@nixpkgs.nixlore.dev>
In-Reply-To: <557792@nixpkgs.nixlore.dev>
References: <557792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557792/commits/3f8437882da4181513e741f63fff50be7fdadeba
X-GitHub-Login: wrench-exile-legacy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/en/ente-desktop/package.nix | 22 +++++++++++++++-------
 1 file changed, 15 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/en/ente-desktop/package.nix b/pkgs/by-name/en/ente-desktop/package.nix
index 8776eed1aedd..c64b14dc46b6 100644
--- a/pkgs/by-name/en/ente-desktop/package.nix
+++ b/pkgs/by-name/en/ente-desktop/package.nix
@@ -16,6 +16,8 @@
   imagemagick,
   makeWrapper,
   vips,
+
+  wasm-bindgen-cli_0_2_125,
 }:
 let
   version = "1.7.27";
@@ -56,13 +58,19 @@ let
     hash = "sha256-iSqxANhb/DC/57Ltw4F9YKjTlJaAeZG3K4NrUN/+omA=";
   };
 
-  webApp = ente-web.overrideAttrs {
-    inherit version src;
-    npmDeps = webNpmDeps;
-    cargoDeps = webCargoDeps;
-
-    _ENTE_IS_DESKTOP = "1";
-  };
+  webApp =
+    (ente-web.override {
+      # This produces an eval error when we're out of sync with ente-web
+      wasm-bindgen-cli_0_2_125 = wasm-bindgen-cli_0_2_125;
+      extraBuildEnv = {
+        _ENTE_IS_DESKTOP = "1";
+      };
+    }).overrideAttrs
+      {
+        inherit version src;
+        npmDeps = webNpmDeps;
+        cargoDeps = webCargoDeps;
+      };
 in
 buildNpmPackage (finalAttrs: {
   pname = "ente-desktop";
