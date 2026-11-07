From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 43/90] ibusMinimal: disable systemd services
Date: Sat, 07 Nov 2026 22:41:40 +0000
Message-ID: <584726.patch.1bc5675d936b@nixpkgs.nixlore.dev>
In-Reply-To: <584726@nixpkgs.nixlore.dev>
References: <584726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584726/commits/1bc5675d936b539f7becb3b4e76a819ebf8edc74
X-GitHub-Login: shelvacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ib/ibus/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ib/ibus/package.nix b/pkgs/by-name/ib/ibus/package.nix
index 3e494fce1cfb..0ecea6d713a3 100644
--- a/pkgs/by-name/ib/ibus/package.nix
+++ b/pkgs/by-name/ib/ibus/package.nix
@@ -30,6 +30,7 @@
   libnotify ? null,
   enableUI ? !libOnly,
   withWayland ? !libOnly,
+  withSystemd ? !libOnly && lib.meta.availableOn stdenv.hostPlatform systemdLibs,
   libxkbcommon,
   wayland,
   wayland-protocols,
@@ -137,6 +138,7 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.enableFeature (!libOnly && dconf != null) "dconf")
     (lib.enableFeature (!libOnly && libnotify != null) "libnotify")
     (lib.enableFeature withWayland "wayland")
+    (lib.enableFeature withSystemd "systemd-services")
     (lib.enableFeature enableUI "ui")
     (lib.enableFeature (!libOnly) "gtk3")
     (lib.enableFeature (!libOnly) "gtk4")
@@ -187,12 +189,14 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     dbus
-    systemdLibs
     dconf
     isocodes
     json-glib
     libx11
   ]
+  ++ lib.optionals withSystemd [
+    systemdLibs
+  ]
   ++ lib.optionals (!libOnly) [
     gtk3
     gtk4
