From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] koodo-reader: use electron_37
Date: Tue, 30 Sep 2025 12:58:02 +0000
Message-ID: <447474.patch.a668f75b3ac3@nixpkgs.nixlore.dev>
In-Reply-To: <447474@nixpkgs.nixlore.dev>
References: <447474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447474/commits/a668f75b3ac33e92c735c59c62c9e5106ae97bd9
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 25eb6f081aac18fe44a0e9d8550284e7ad2520c3)
---
 .../by-name/ko/koodo-reader/bump-node-abi.patch | 17 +++++++++++++++++
 pkgs/by-name/ko/koodo-reader/package.nix        | 12 ++++++++----
 2 files changed, 25 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/by-name/ko/koodo-reader/bump-node-abi.patch

diff --git a/pkgs/by-name/ko/koodo-reader/bump-node-abi.patch b/pkgs/by-name/ko/koodo-reader/bump-node-abi.patch
new file mode 100644
index 000000000000..ca73761e30f9
--- /dev/null
+++ b/pkgs/by-name/ko/koodo-reader/bump-node-abi.patch
@@ -0,0 +1,17 @@
+diff --git a/yarn.lock b/yarn.lock
+index 83cf080..8bee81e 100644
+--- a/yarn.lock
++++ b/yarn.lock
+@@ -10914,9 +10914,9 @@ node-abi@^3.0.0, node-abi@^3.3.0:
+     semver "^7.3.5"
+ 
+ node-abi@^3.45.0:
+-  version "3.74.0"
+-  resolved "https://registry.yarnpkg.com/node-abi/-/node-abi-3.74.0.tgz#5bfb4424264eaeb91432d2adb9da23c63a301ed0"
+-  integrity sha512-c5XK0MjkGBrQPGYG24GBADZud0NCbznxNx0ZkS+ebUTrmV1qTDxPxSL8zEAPURXSbLRWVexxmP4986BziahL5w==
++  version "3.77.0"
++  resolved "https://registry.yarnpkg.com/node-abi/-/node-abi-3.77.0.tgz#3ad90d5c9d45663420e5aa4ff58dbf4e3625419a"
++  integrity sha512-DSmt0OEcLoK4i3NuscSbGjOf3bqiDEutejqENSplMSFA/gmB8mkED9G4pKWnPl7MDU4rSHebKPHeitpDfyH0cQ==
+   dependencies:
+     semver "^7.3.5"
+ 
diff --git a/pkgs/by-name/ko/koodo-reader/package.nix b/pkgs/by-name/ko/koodo-reader/package.nix
index f3bfb0b35107..34f6ebf93089 100644
--- a/pkgs/by-name/ko/koodo-reader/package.nix
+++ b/pkgs/by-name/ko/koodo-reader/package.nix
@@ -14,11 +14,11 @@
   wrapGAppsHook3,
   xcbuild,
 
-  electron_35,
+  electron_37,
 }:
 
 let
-  electron = electron_35; # don't use latest electron to avoid going over the supported abi numbers
+  electron = electron_37; # don't use latest electron to avoid going over the supported abi numbers
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "koodo-reader";
@@ -31,9 +31,13 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-t93yRd9TrtGZogjpSy0Bse0cM5BFyMaSxFYQFZZyvPM=";
   };
 
+  patches = [
+    ./bump-node-abi.patch
+  ];
+
   offlineCache = fetchYarnDeps {
-    inherit (finalAttrs) src;
-    hash = "sha256-NCnIayneTJqkNHHO98iS4bp7mlV3WHXF9Z7F5zKpD8I=";
+    inherit (finalAttrs) src patches;
+    hash = "sha256-gRaHVWSTBwjVcswy6DVk5yLympudbDcKkvWDry4rsvI=";
   };
 
   nativeBuildInputs = [
