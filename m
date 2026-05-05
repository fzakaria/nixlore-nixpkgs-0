From: "twoneis" <git@chpu.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] osmium: add update script
Date: Tue, 05 May 2026 15:28:18 +0000
Message-ID: <516912.patch.d72ac80f1824@nixpkgs.nixlore.dev>
In-Reply-To: <516912@nixpkgs.nixlore.dev>
References: <516912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516912/commits/d72ac80f18247f50c396e561fe1265580e7ceb9c
X-GitHub-Login: twoneis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/os/osmium/package.nix | 23 +++++++++++++++++++++--
 1 file changed, 21 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/os/osmium/package.nix b/pkgs/by-name/os/osmium/package.nix
index 7eb3de6fd611..b36d9ad1aeff 100644
--- a/pkgs/by-name/os/osmium/package.nix
+++ b/pkgs/by-name/os/osmium/package.nix
@@ -24,14 +24,18 @@
   gtk3,
   libnotify,
   libpulseaudio,
+  writeShellApplication,
+  curl,
+  yq,
+  common-updater-scripts,
 }:
 
 stdenv.mkDerivation rec {
   pname = "osmium";
-  version = "0.0.19";
+  version = "0.0.19-alpha";
 
   src = fetchurl {
-    url = "https://updater.osmium.chat/Osmium-${version}-alpha-x64.tar.gz";
+    url = "https://updater.osmium.chat/Osmium-${version}-x64.tar.gz";
     hash = "sha256-Qwh6K2QlJJapqR0BkaA0LvwLEsqktnLzOnyJg+7sMFo=";
   };
 
@@ -98,6 +102,21 @@ stdenv.mkDerivation rec {
     startupWMClass = "Osmium";
   };
 
+  passthru = {
+    updateScript = lib.getExe (writeShellApplication {
+      name = "update-osmium";
+      runtimeInputs = [
+        curl
+        yq
+        common-updater-scripts
+      ];
+      text = ''
+        version="$(curl -s https://updater.osmium.chat/alpha-linux.yml | yq .version)"
+        update-source-version osmium "${version}"
+      '';
+    });
+  };
+
   meta = {
     description = "Globally distributed community messaging and voice/video platform";
     homepage = "https://osmium.chat/";
