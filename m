From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] blockbench: 5.0.7 -> 5.1.1
Date: Tue, 24 Mar 2026 19:31:49 +0000
Message-ID: <503128.patch.b6f5a4333674@nixpkgs.nixlore.dev>
In-Reply-To: <503128@nixpkgs.nixlore.dev>
References: <503128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503128/commits/b6f5a43336749a0b0106c4a5d67e80d5589c4efa
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: TomaSajt <62384384+TomaSajt@users.noreply.github.com>
---
 .../dont-assume-opening-app-asar.patch        | 15 ++++++++++++
 pkgs/by-name/bl/blockbench/package.nix        | 23 ++++++++-----------
 2 files changed, 25 insertions(+), 13 deletions(-)
 create mode 100644 pkgs/by-name/bl/blockbench/dont-assume-opening-app-asar.patch

diff --git a/pkgs/by-name/bl/blockbench/dont-assume-opening-app-asar.patch b/pkgs/by-name/bl/blockbench/dont-assume-opening-app-asar.patch
new file mode 100644
index 000000000000..bb663d2dde2b
--- /dev/null
+++ b/pkgs/by-name/bl/blockbench/dont-assume-opening-app-asar.patch
@@ -0,0 +1,15 @@
+diff --git a/js/desktop.js b/js/desktop.js
+index f3fcb25..a92a884 100644
+--- a/js/desktop.js
++++ b/js/desktop.js
+@@ -123,7 +123,9 @@ export function loadOpenWithBlockbenchFile() {
+ 	})
+ 	if (electron.process.argv.length >= 2) {
+ 		let path = electron.process.argv.last();
+-		load(path);
++		if (!path.endsWith("app.asar")) {
++			load(path);
++		}
+ 	}
+ }
+ console.log('Electron '+process.versions.electron+', Node '+process.versions.node)
diff --git a/pkgs/by-name/bl/blockbench/package.nix b/pkgs/by-name/bl/blockbench/package.nix
index 41a5d0589a5d..3d3227b43822 100644
--- a/pkgs/by-name/bl/blockbench/package.nix
+++ b/pkgs/by-name/bl/blockbench/package.nix
@@ -3,7 +3,6 @@
   stdenv,
   buildNpmPackage,
   fetchFromGitHub,
-  fetchpatch,
   makeWrapper,
   imagemagick,
   copyDesktopItems,
@@ -13,15 +12,22 @@
 
 buildNpmPackage rec {
   pname = "blockbench";
-  version = "5.0.7";
+  version = "5.1.1";
 
   src = fetchFromGitHub {
     owner = "JannisX11";
     repo = "blockbench";
     tag = "v${version}";
-    hash = "sha256-JXOO2+UPMOGSuvez8ektbD5waPKatMggKn+MuH9Qkrs=";
+    hash = "sha256-bvstexoBQylLmTMzAhId+1HvC3iiL3tPahGhwZ5Yroo=";
   };
 
+  patches = [
+    # On linux we're running Blockbench by giving the path to the app.asar file to the electron executable,
+    # but Blockbench assumes paths at the and og the argv are files to be opened
+    # This patch disables trying to open the app.asar file
+    ./dont-assume-opening-app-asar.patch
+  ];
+
   nativeBuildInputs = [
     makeWrapper
   ]
@@ -30,16 +36,7 @@ buildNpmPackage rec {
     copyDesktopItems
   ];
 
-  patches = [
-    (fetchpatch {
-      # fixes https://github.com/JannisX11/blockbench/issues/3237
-      name = "bump-electron-builder.patch";
-      url = "https://github.com/JannisX11/blockbench/commit/dee9ae271f252d4bb3f98c13c4a1abaaeedd1feb.patch";
-      hash = "sha256-XpdqeCKoWsUieOMWhxVsEQ2r0qR+iiXKnVRfNYERDQs=";
-    })
-  ];
-
-  npmDepsHash = "sha256-T3yenZCkOrGOWJBxqe0RG39jWYfpsXStblf5Jx4dtF0=";
+  npmDepsHash = "sha256-1CCYk3cKFdLhx8oC5XreFCf5sL/7eKjOfXCmHt7hZrM=";
   makeCacheWritable = true;
 
   env.ELECTRON_SKIP_BINARY_DOWNLOAD = 1;
