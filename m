From: "Mira Chacku Purakal" <git@chpu.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] osmium: fix update script
Date: Mon, 15 Jun 2026 21:30:36 +0000
Message-ID: <532088.patch.47e7247f8b48@nixpkgs.nixlore.dev>
In-Reply-To: <532088@nixpkgs.nixlore.dev>
References: <532088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532088/commits/47e7247f8b4845cdd2dedfcc009f420cc722a93b
X-GitHub-Login: twoneis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/os/osmium/package.nix | 16 +---------------
 pkgs/by-name/os/osmium/update.sh   |  5 +++++
 2 files changed, 6 insertions(+), 15 deletions(-)
 create mode 100755 pkgs/by-name/os/osmium/update.sh

diff --git a/pkgs/by-name/os/osmium/package.nix b/pkgs/by-name/os/osmium/package.nix
index b8f515f72ec5..fd86341e66ac 100644
--- a/pkgs/by-name/os/osmium/package.nix
+++ b/pkgs/by-name/os/osmium/package.nix
@@ -25,9 +25,6 @@
   libnotify,
   libpulseaudio,
   writeShellApplication,
-  curl,
-  yq,
-  common-updater-scripts,
 }:
 
 stdenv.mkDerivation rec {
@@ -108,18 +105,7 @@ stdenv.mkDerivation rec {
   };
 
   passthru = {
-    updateScript = lib.getExe (writeShellApplication {
-      name = "update-osmium";
-      runtimeInputs = [
-        curl
-        yq
-        common-updater-scripts
-      ];
-      text = ''
-        version="$(curl -s https://updater.osmium.chat/alpha-linux.yml | yq .version)"
-        update-source-version osmium "$version"
-      '';
-    });
+    updateScript = ./update.sh;
   };
 
   meta = {
diff --git a/pkgs/by-name/os/osmium/update.sh b/pkgs/by-name/os/osmium/update.sh
new file mode 100755
index 000000000000..cc6387968829
--- /dev/null
+++ b/pkgs/by-name/os/osmium/update.sh
@@ -0,0 +1,5 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl yq common-updater-scripts
+
+version="$(curl -s https://updater.osmium.chat/alpha-linux.yml | yq -r .version)"
+update-source-version osmium "$version"
