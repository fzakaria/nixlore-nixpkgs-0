From: "Florian" <florian.brandes@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pgadmin4: 9.15 -> 9.16
Date: Sun, 21 Jun 2026 09:40:21 +0000
Message-ID: <533864.patch.8f50954b4e66@nixpkgs.nixlore.dev>
In-Reply-To: <533864@nixpkgs.nixlore.dev>
References: <533864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533864/commits/8f50954b4e66e1480481aeae50f8305b4b269f30
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Florian <florian.brandes@posteo.de>
---
 pkgs/by-name/pg/pgadmin4/package.nix             | 12 +++---------
 pkgs/by-name/pg/pgadmin4/update.sh               |  4 +---
 pkgs/by-name/pg/pgadmin4/yarn-4.16-support.patch | 12 ------------
 3 files changed, 4 insertions(+), 24 deletions(-)
 delete mode 100644 pkgs/by-name/pg/pgadmin4/yarn-4.16-support.patch

diff --git a/pkgs/by-name/pg/pgadmin4/package.nix b/pkgs/by-name/pg/pgadmin4/package.nix
index 079972b259f0..2da959545789 100644
--- a/pkgs/by-name/pg/pgadmin4/package.nix
+++ b/pkgs/by-name/pg/pgadmin4/package.nix
@@ -9,24 +9,21 @@
   yarn-berry_4,
   nodejs,
   stdenv,
-  pkgsBuildHost,
   server-mode ? true,
 }:
 
 let
   pname = "pgadmin";
-  version = "9.15";
-  yarnHash = "sha256-ey3JyQy4L6R6UqzRTT9qY9Z6Se62UGrX75hpNEOQxTU=";
+  version = "9.16";
+  yarnHash = "sha256-AesYuEyjTNFC4yDGDXQqpWPIv7DFh6j+RNKj/60nGD4=";
 
   src = fetchFromGitHub {
     owner = "pgadmin-org";
     repo = "pgadmin4";
     rev = "REL-${lib.versions.major version}_${lib.versions.minor version}";
-    hash = "sha256-a8DacMPXgDP633T0zRX45vHTrkb+2ys74XPErLPMz3E=";
+    hash = "sha256-7KPY/yC9Tb/7JxmDx6XzIM3c4cWqGUVwLeLL7fRZCWA=";
   };
 
-  yarnPatch = ./yarn-4.16-support.patch;
-
   # keep the scope, as it is used throughout the derivation and tests
   # this also makes potential future overrides easier
   pythonPackages = python3.pkgs.overrideScope (final: prev: { });
@@ -52,7 +49,6 @@ pythonPackages.buildPythonApplication rec {
     inherit missingHashes;
     src = src + "/web";
     hash = yarnHash;
-    patches = [ yarnPatch ];
   };
 
   # from Dockerfile
@@ -113,8 +109,6 @@ pythonPackages.buildPythonApplication rec {
     echo Building the web frontend...
     cd web
     (
-      PATH=$PATH:${lib.makeBinPath [ pkgsBuildHost.git ]}
-      git apply ${yarnPatch}
       export LD=$CC # https://github.com/imagemin/optipng-bin/issues/108
       yarnBerryConfigHook
     )
diff --git a/pkgs/by-name/pg/pgadmin4/update.sh b/pkgs/by-name/pg/pgadmin4/update.sh
index 04aac8097c6b..373ed1fb680c 100755
--- a/pkgs/by-name/pg/pgadmin4/update.sh
+++ b/pkgs/by-name/pg/pgadmin4/update.sh
@@ -1,5 +1,5 @@
 #!/usr/bin/env nix-shell
-#!nix-shell -i bash -p curl wget jq common-updater-scripts yarn-berry_4 yarn-berry_4.yarn-berry-fetcher
+#!nix-shell -i bash -p curl wget jq common-updater-scripts yarn-berry_4 yarn-berry_4.yarn-berry-fetcher nix-prefetch-git git
 
 set -eu -o pipefail
 
@@ -42,8 +42,6 @@ wget -c $url
 tar -xzf "pgadmin4-$newest_version.tar.gz"
 cd "pgadmin4-$newest_version/web"
 
-git apply ${scriptDir}/yarn-4.16-support.patch
-
 printf "Will now generate the hash. This will download the packages to the nix store and also take some time\n"
 yarn-berry-fetcher missing-hashes yarn.lock > missing-hashes.json
 if [[ $(wc -l <missing-hashes.json) -ge 2 ]]; then
diff --git a/pkgs/by-name/pg/pgadmin4/yarn-4.16-support.patch b/pkgs/by-name/pg/pgadmin4/yarn-4.16-support.patch
deleted file mode 100644
index 9a8fc3ec6582..000000000000
--- a/pkgs/by-name/pg/pgadmin4/yarn-4.16-support.patch
+++ /dev/null
@@ -1,12 +0,0 @@
-diff --git a/yarn.lock b/yarn.lock
---- a/yarn.lock
-+++ b/yarn.lock
-@@ -2,7 +2,7 @@
- # Manual changes might be lost - proceed with caution!
- 
- __metadata:
--  version: 9
-+  version: 10
-   cacheKey: 10c0
- 
- "@adobe/css-tools@npm:^4.4.0":
