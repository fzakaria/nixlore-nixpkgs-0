From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pantheon.switchboard-plug-bluetooth: 8.0.1 -> 8.0.2
Date: Sat, 26 Jul 2025 13:01:34 +0000
Message-ID: <428599.patch.37051bfdb52e@nixpkgs.nixlore.dev>
In-Reply-To: <428599@nixpkgs.nixlore.dev>
References: <428599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428599/commits/37051bfdb52e30af72de543c05a7a0cae0e11eab
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/elementary/settings-bluetooth/compare/8.0.1...8.0.2
---
 .../apps/switchboard-plugs/bluetooth/default.nix       | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/desktops/pantheon/apps/switchboard-plugs/bluetooth/default.nix b/pkgs/desktops/pantheon/apps/switchboard-plugs/bluetooth/default.nix
index 44636e12b127..80853ab0cf25 100644
--- a/pkgs/desktops/pantheon/apps/switchboard-plugs/bluetooth/default.nix
+++ b/pkgs/desktops/pantheon/apps/switchboard-plugs/bluetooth/default.nix
@@ -13,19 +13,20 @@
   granite7,
   gtk4,
   bluez,
+  elementary-bluetooth-daemon,
   switchboard,
   wingpanel-indicator-bluetooth,
 }:
 
 stdenv.mkDerivation rec {
   pname = "switchboard-plug-bluetooth";
-  version = "8.0.1";
+  version = "8.0.2";
 
   src = fetchFromGitHub {
     owner = "elementary";
-    repo = pname;
+    repo = "settings-bluetooth";
     rev = version;
-    sha256 = "sha256-NefWnkI7K6I1JY3UG9wUbB/yF3R8tUdPb4tAafiTR3o=";
+    hash = "sha256-D2kigdGdmDtFWt/hldzHm+QqlGl6RBExhcdurLtCM1Q=";
   };
 
   nativeBuildInputs = [
@@ -38,6 +39,7 @@ stdenv.mkDerivation rec {
 
   buildInputs = [
     bluez
+    elementary-bluetooth-daemon # settings schema
     granite7
     gtk4
     libadwaita
@@ -52,7 +54,7 @@ stdenv.mkDerivation rec {
 
   meta = with lib; {
     description = "Switchboard Bluetooth Plug";
-    homepage = "https://github.com/elementary/switchboard-plug-bluetooth";
+    homepage = "https://github.com/elementary/settings-bluetooth";
     license = licenses.gpl3Plus;
     platforms = platforms.linux;
     teams = [ teams.pantheon ];
