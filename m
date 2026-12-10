From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pnpm_12: fix CVE-2026-145650
Date: Thu, 10 Dec 2026 12:01:51 +0000
Message-ID: <600312.patch.1ee2603d7bdf@nixpkgs.nixlore.dev>
In-Reply-To: <600312@nixpkgs.nixlore.dev>
References: <600312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600312/commits/1ee2603d7bdf8dc272624eb280323905f9cc0317
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 55fc26ea8bcf40e47e92fc39012cd2c9475265e2)
---
 pkgs/development/tools/pnpm/default.nix      | 13 +++++++++++++
 pkgs/development/tools/pnpm/generic-rust.nix |  8 +++++++-
 2 files changed, 20 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/pnpm/default.nix b/pkgs/development/tools/pnpm/default.nix
index 82563afd8ead..e22a9f34892a 100644
--- a/pkgs/development/tools/pnpm/default.nix
+++ b/pkgs/development/tools/pnpm/default.nix
@@ -1,6 +1,7 @@
 {
   lib,
   callPackage,
+  fetchpatch,
 }:
 let
   inherit (lib) mapAttrs' nameValuePair;
@@ -94,6 +95,18 @@ let
       version = "12.9.0";
       srcHash = "sha256-lcs9nh9GIKfy5QYabUCj/pIpePAjLeeKBlu4UKm8zgM=";
       cargoHash = "sha256-Kyow1HuClzc8qBh1GUUaboOB28ut321hUNVSzctyKEE=";
+      patches = [
+        (fetchpatch {
+          name = "CVE-2026-145650.patch";
+          url = "https://github.com/pnpm/pnpm/commit/6bfdae0fbb280b0774e1e8a2cf75932692e81cf8.patch?full_index=1";
+          excludes = [
+            ".changeset/*"
+            "*/tests/*"
+            "*/tests.rs"
+          ];
+          hash = "sha256-1drm6HKIeC83aNS9dJyBTlZA4q3M1zeIGWsJgV2TD0M=";
+        })
+      ];
       # webpki-root-certs 1.0.10 removes emSign ECC Root CA - G3.
       # rustls-webpki 0.103.16 blocks the revoked eMudhra intermediates.
       cargoPatches = [ ./12-bump-webpki.patch ];
diff --git a/pkgs/development/tools/pnpm/generic-rust.nix b/pkgs/development/tools/pnpm/generic-rust.nix
index 3b1e5e843e07..1e0be1a8a17b 100644
--- a/pkgs/development/tools/pnpm/generic-rust.nix
+++ b/pkgs/development/tools/pnpm/generic-rust.nix
@@ -13,6 +13,7 @@
   version,
   srcHash,
   cargoHash,
+  patches ? [ ],
   cargoPatches ? [ ],
   knownVulnerabilities ? [ ],
 }:
@@ -21,7 +22,12 @@ let
 in
 rustPackages_1_97.rustPlatform.buildRustPackage (finalAttrs: {
   pname = "pnpm";
-  inherit version cargoHash cargoPatches;
+  inherit
+    version
+    cargoHash
+    cargoPatches
+    patches
+    ;
 
   src = fetchFromGitHub {
     owner = "pnpm";
