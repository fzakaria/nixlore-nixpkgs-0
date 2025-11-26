From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] pantheon.elementary-settings-daemon: 8.3.1 -> 8.4.0
Date: Wed, 26 Nov 2025 13:42:35 +0000
Message-ID: <465266.patch.61cf70612a82@nixpkgs.nixlore.dev>
In-Reply-To: <465266@nixpkgs.nixlore.dev>
References: <465266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465266/commits/61cf70612a8212de009d93f7d3d80563263ef042
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/elementary/settings-daemon/compare/8.3.1...8.4.0
---
 nixos/modules/services/desktop-managers/pantheon.nix        | 1 +
 .../services/elementary-settings-daemon/default.nix         | 6 ++++--
 2 files changed, 5 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/desktop-managers/pantheon.nix b/nixos/modules/services/desktop-managers/pantheon.nix
index add53a56b3d1..ef2d8ff30fdc 100644
--- a/nixos/modules/services/desktop-managers/pantheon.nix
+++ b/nixos/modules/services/desktop-managers/pantheon.nix
@@ -193,6 +193,7 @@ in
         pantheon.gala
         pantheon.gnome-settings-daemon
         pantheon.elementary-session-settings
+        pantheon.elementary-settings-daemon
       ];
       programs.dconf.enable = true;
       networking.networkmanager.enable = mkDefault true;
diff --git a/pkgs/desktops/pantheon/services/elementary-settings-daemon/default.nix b/pkgs/desktops/pantheon/services/elementary-settings-daemon/default.nix
index 4d6044f19e80..921c26f78515 100644
--- a/pkgs/desktops/pantheon/services/elementary-settings-daemon/default.nix
+++ b/pkgs/desktops/pantheon/services/elementary-settings-daemon/default.nix
@@ -15,6 +15,7 @@
   geoclue2,
   gexiv2,
   glib,
+  gnome-settings-daemon,
   gobject-introspection,
   gtk3,
   granite,
@@ -26,13 +27,13 @@
 
 stdenv.mkDerivation rec {
   pname = "elementary-settings-daemon";
-  version = "8.3.1";
+  version = "8.4.0";
 
   src = fetchFromGitHub {
     owner = "elementary";
     repo = "settings-daemon";
     rev = version;
-    sha256 = "sha256-bYwgxUrPMDaxv/Vv+DuMUzOT1/GRcvNHZW+fjiN5Kdo=";
+    sha256 = "sha256-VdvwrkafZJ0+z2MYWT83POdo8dZrSAOL5RhAiwGEc2g=";
   };
 
   nativeBuildInputs = [
@@ -53,6 +54,7 @@ stdenv.mkDerivation rec {
     geoclue2
     gexiv2
     glib
+    gnome-settings-daemon # org.gnome.settings-daemon.* gschema
     gtk3
     granite
     libgee
