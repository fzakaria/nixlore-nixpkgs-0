From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/15] ente-desktop: make compatible with structuredAttrs and avoid version drift with wasm-bindgen-cli
Date: Fri, 30 Oct 2026 23:31:12 +0000
Message-ID: <581187.patch.fe927eb86d07@nixpkgs.nixlore.dev>
In-Reply-To: <581187@nixpkgs.nixlore.dev>
References: <581187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581187/commits/fe927eb86d07740ccce0439e86ff408a753470d3
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3f8437882da4181513e741f63fff50be7fdadeba)
---
 pkgs/by-name/en/ente-desktop/package.nix | 22 +++++++++++++++-------
 1 file changed, 15 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/en/ente-desktop/package.nix b/pkgs/by-name/en/ente-desktop/package.nix
index 34589b871f1e..0a7ec3119b70 100644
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
