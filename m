From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] noriskclient-launcher-unwrapped: 0.6.14 -> 0.6.16
Date: Thu, 08 Jan 2026 21:38:03 +0000
Message-ID: <478208.patch.85f5281dee9d@nixpkgs.nixlore.dev>
In-Reply-To: <478208@nixpkgs.nixlore.dev>
References: <478208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478208/commits/85f5281dee9d73f9e9632b089e07c4c6e269ef87
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 421c2eaa8e66b480e9eb5ccb5c3e8582d40e6872)
---
 .../disable-bundling.patch                         | 14 +++++++-------
 .../no/noriskclient-launcher-unwrapped/package.nix |  8 ++++----
 2 files changed, 11 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/no/noriskclient-launcher-unwrapped/disable-bundling.patch b/pkgs/by-name/no/noriskclient-launcher-unwrapped/disable-bundling.patch
index 8666b86ddfef..0058be312b92 100644
--- a/pkgs/by-name/no/noriskclient-launcher-unwrapped/disable-bundling.patch
+++ b/pkgs/by-name/no/noriskclient-launcher-unwrapped/disable-bundling.patch
@@ -1,17 +1,17 @@
 diff --git a/src-tauri/tauri.conf.json b/src-tauri/tauri.conf.json
-index bb58d13..c1046f8 100644
+index 5f41e46..12d859e 100644
 --- a/src-tauri/tauri.conf.json
 +++ b/src-tauri/tauri.conf.json
-@@ -100,7 +100,7 @@
+@@ -109,7 +109,7 @@
          }
        }
      },
 -    "active": true,
 +    "active": false,
-     "targets": ["app", "dmg", "deb", "appimage", "nsis"],
-     "icon": [
-       "icons/32x32.png",
-@@ -109,7 +109,7 @@
+     "targets": [
+       "app",
+       "dmg",
+@@ -124,7 +124,7 @@
        "icons/icon.icns",
        "icons/icon.ico"
      ],
@@ -19,4 +19,4 @@ index bb58d13..c1046f8 100644
 +    "createUpdaterArtifacts": false,
      "fileAssociations": [
        {
-         "ext": ["noriskpack"],
+         "ext": [
diff --git a/pkgs/by-name/no/noriskclient-launcher-unwrapped/package.nix b/pkgs/by-name/no/noriskclient-launcher-unwrapped/package.nix
index b4b8adfbea7c..28e138fb7fa0 100644
--- a/pkgs/by-name/no/noriskclient-launcher-unwrapped/package.nix
+++ b/pkgs/by-name/no/noriskclient-launcher-unwrapped/package.nix
@@ -18,18 +18,18 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "noriskclient-launcher-unwrapped";
-  version = "0.6.14";
+  version = "0.6.16";
 
   src = fetchFromGitHub {
     owner = "NoRiskClient";
     repo = "noriskclient-launcher";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-9UUNIS8r/695maQ2j2+Wj2L5qy55Wfs/MNhKJnwC6GI=";
+    hash = "sha256-xYbQC7KLYKB2nU+bTl8jMMkfSuq7p8RNr8nJyLEQb1c=";
   };
 
   yarnOfflineCache = fetchYarnDeps {
     yarnLock = "${finalAttrs.src}/yarn.lock";
-    hash = "sha256-IWgP4VEyEBNsxALKGMpk8WZCIc76qcEu5K+kYqsdYkQ=";
+    hash = "sha256-tRvtYeOUn3xm7dhLWnzlpS8SK8NVVQAtNgvyiM48X28=";
   };
 
   patches = [
@@ -45,7 +45,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
       --replace-fail "libayatana-appindicator3.so.1" "${libayatana-appindicator}/lib/libayatana-appindicator3.so.1"
   '';
 
-  cargoHash = "sha256-heSUEW7r9Lt26Fu68Jo/7BHW6Qmp8GrRSavukCS+ySk=";
+  cargoHash = "sha256-mldZg4Y12o6Laf2RJSeLzKCcqBpFesUbHhmxRjT9MDI=";
 
   cargoRoot = "src-tauri";
   buildAndTestSubdir = finalAttrs.cargoRoot;
