From: =?utf-8?q?Domen_Ko=C5=BEar?= <domen@cachix.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/geoclue2: add D-Bus policy to access wpa_supplicant
Date: Thu, 22 Jan 2026 16:57:58 +0000
Message-ID: <482749.patch.62483abd3192@nixpkgs.nixlore.dev>
In-Reply-To: <482749@nixpkgs.nixlore.dev>
References: <482749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482749/commits/62483abd31926b5cb503ce7c21e3cb069bcaf6a4
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When WiFi-based geolocation is enabled, geoclue needs to communicate
with wpa_supplicant via D-Bus to scan WiFi networks. However,
wpa_supplicant's default D-Bus policy only allows root access.

This adds a D-Bus policy that allows the geoclue user to send requests
to and receive responses from wpa_supplicant when enableWifi is true.

Without this fix, geoclue reports "No WiFi networks found" and falls
back to less accurate IP-based geolocation.

Co-Authored-By: Claude Opus 4.5 <noreply@anthropic.com>
---
 nixos/modules/services/desktops/geoclue2.nix | 22 +++++++++++++++++++-
 1 file changed, 21 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/desktops/geoclue2.nix b/nixos/modules/services/desktops/geoclue2.nix
index ffc48d6b9435..0524779fe1bd 100644
--- a/nixos/modules/services/desktops/geoclue2.nix
+++ b/nixos/modules/services/desktops/geoclue2.nix
@@ -254,7 +254,27 @@ in
 
     environment.systemPackages = [ cfg.package ];
 
-    services.dbus.packages = [ cfg.package ];
+    services.dbus.packages = [
+      cfg.package
+    ]
+    ++ lib.optionals cfg.enableWifi [
+      # Allow geoclue to access wpa_supplicant for WiFi-based geolocation
+      (pkgs.writeTextFile {
+        name = "geoclue-wpa-dbus-policy";
+        destination = "/share/dbus-1/system.d/geoclue-wpa.conf";
+        text = ''
+          <!DOCTYPE busconfig PUBLIC
+            "-//freedesktop//DTD D-BUS Bus Configuration 1.0//EN"
+            "http://www.freedesktop.org/standards/dbus/1.0/busconfig.dtd">
+          <busconfig>
+            <policy user="geoclue">
+              <allow send_destination="fi.w1.wpa_supplicant1"/>
+              <allow receive_sender="fi.w1.wpa_supplicant1"/>
+            </policy>
+          </busconfig>
+        '';
+      })
+    ];
 
     systemd.packages = [ cfg.package ];
 
