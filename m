From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] grafana-alloy: expose npmDeps separately
Date: Tue, 13 Jan 2026 12:09:01 +0000
Message-ID: <479654.patch.dd0704543755@nixpkgs.nixlore.dev>
In-Reply-To: <479654@nixpkgs.nixlore.dev>
References: <479654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479654/commits/dd0704543755363511b88ac862b2d46321baf848
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With this, nix-update is able to correctly update the frontend npm deps
hash.

(cherry picked from commit 173f38f6a640f941edde2a17bcf5adccfe709edc)
---
 pkgs/by-name/gr/grafana-alloy/package.nix | 36 +++++++++++++----------
 1 file changed, 20 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/gr/grafana-alloy/package.nix b/pkgs/by-name/gr/grafana-alloy/package.nix
index 0cdea5b59dd9..7e214ba56ee8 100644
--- a/pkgs/by-name/gr/grafana-alloy/package.nix
+++ b/pkgs/by-name/gr/grafana-alloy/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchNpmDeps,
   buildGoModule,
   buildNpmPackage,
   systemd,
@@ -24,24 +25,27 @@ buildGoModule (finalAttrs: rec {
     hash = "sha256-DfezWaLbCty8FiFA+oEqiDoZ1QKIdYGtywQ6t2vm/N0=";
   };
 
-  frontend =
-    let
-      fsrc = "${src}/internal/web/ui";
-    in
-    buildNpmPackage {
-      pname = "alloy-frontend";
-      inherit version;
+  npmDeps = fetchNpmDeps {
+    src = "${finalAttrs.src}/internal/web/ui";
+    hash = "sha256-mEcPH+kuj+o60sK+JsRAwHauT7vHnZQZ+KBhKcDSeok=";
+  };
 
-      src = fsrc;
+  frontend = buildNpmPackage {
+    pname = "alloy-frontend";
+    inherit version src;
 
-      npmDepsHash = "sha256-mEcPH+kuj+o60sK+JsRAwHauT7vHnZQZ+KBhKcDSeok=";
+    inherit npmDeps;
+    sourceRoot = "${src.name}/internal/web/ui";
 
-      installPhase = ''
-        mkdir $out
-        cp -av dist $out/share
-      '';
+    installPhase = ''
+      runHook preInstall
 
-    };
+      mkdir $out
+      cp -av dist $out/share
+
+      runHook postInstall
+    '';
+  };
 
   proxyVendor = true;
   vendorHash = "sha256-pZNPJ4rSsvOHubCYKx+CblOUwI6eb6ckHwzRRtyRNu4=";
@@ -126,8 +130,8 @@ buildGoModule (finalAttrs: rec {
         "v(.+)"
       ];
     };
-    # alias for nix-update to be able to find and update this attribute
-    inherit frontend;
+    # for nix-update to be able to find and update the hash
+    inherit npmDeps;
   };
 
   meta = {
