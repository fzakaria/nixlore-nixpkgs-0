From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 028/100] evolution-data-server: 3.62.0 -> 3.62.1
Date: Sat, 14 Nov 2026 01:43:03 +0000
Message-ID: <587931.patch.a9d3f8b9c1d3@nixpkgs.nixlore.dev>
In-Reply-To: <587931@nixpkgs.nixlore.dev>
References: <587931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587931/commits/a9d3f8b9c1d34aa6bb69ddb5126cb0aaaad7fe41
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/evolution-data-server/-/compare/3.62.0...3.62.1

This fixes the following security issue:

CVE-2026-110777
https://github.com/NixOS/nixpkgs/issues/574388
https://gitlab.gnome.org/GNOME/evolution-data-server/-/issues/672
---
 .../evolution-data-server/hardcode-gsettings.patch | 14 +++++++-------
 pkgs/by-name/ev/evolution-data-server/package.nix  | 12 ++++++++++--
 2 files changed, 17 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/ev/evolution-data-server/hardcode-gsettings.patch b/pkgs/by-name/ev/evolution-data-server/hardcode-gsettings.patch
index 4e7825882f29..33815fced8df 100644
--- a/pkgs/by-name/ev/evolution-data-server/hardcode-gsettings.patch
+++ b/pkgs/by-name/ev/evolution-data-server/hardcode-gsettings.patch
@@ -178,10 +178,10 @@ index 8bf2aed..5090738 100644
  	cbc->priv->update_alarms_id = 0;
  	cbc->priv->alarm_enabled = FALSE;
 diff --git a/src/calendar/backends/file/e-cal-backend-file.c b/src/calendar/backends/file/e-cal-backend-file.c
-index ccf87f0..228c546 100644
+index 67ea115..f0f5936 100644
 --- a/src/calendar/backends/file/e-cal-backend-file.c
 +++ b/src/calendar/backends/file/e-cal-backend-file.c
-@@ -3698,7 +3698,20 @@ e_cal_backend_file_receive_objects (ECalBackendSync *backend,
+@@ -3701,7 +3701,20 @@ e_cal_backend_file_receive_objects (ECalBackendSync *backend,
  			if (is_declined) {
  				GSettings *settings;
  
@@ -244,7 +244,7 @@ index a51c457..13cb4fe 100644
  		g_signal_connect_object (
  			watcher->priv->desktop_settings,
 diff --git a/src/calendar/libedata-cal/e-cal-meta-backend.c b/src/calendar/libedata-cal/e-cal-meta-backend.c
-index 5e5db03..3279dcf 100644
+index 6c080be..409852f 100644
 --- a/src/calendar/libedata-cal/e-cal-meta-backend.c
 +++ b/src/calendar/libedata-cal/e-cal-meta-backend.c
 @@ -149,7 +149,18 @@ ecmb_is_power_saver_enabled (void)
@@ -267,7 +267,7 @@ index 5e5db03..3279dcf 100644
  
  	if (g_settings_get_boolean (settings, "limit-operations-in-power-saver-mode")) {
  		GPowerProfileMonitor *power_monitor;
-@@ -2606,7 +2617,20 @@ ecmb_receive_object_sync (ECalMetaBackend *meta_backend,
+@@ -2610,7 +2621,20 @@ ecmb_receive_object_sync (ECalMetaBackend *meta_backend,
  			if (is_declined) {
  				GSettings *settings;
  
@@ -507,7 +507,7 @@ index d354463..1c02ad1 100644
  		g_object_unref (settings);
  
 diff --git a/src/libedataserver/e-oauth2-service.c b/src/libedataserver/e-oauth2-service.c
-index 801fc67..281125b 100644
+index 9126b92..26f628f 100644
 --- a/src/libedataserver/e-oauth2-service.c
 +++ b/src/libedataserver/e-oauth2-service.c
 @@ -89,7 +89,18 @@ eos_default_guess_can_process (EOAuth2Service *service,
@@ -531,10 +531,10 @@ index 801fc67..281125b 100644
  	g_object_unref (settings);
  
 diff --git a/src/libedataserver/e-source-registry.c b/src/libedataserver/e-source-registry.c
-index d336cc9..42dd5ab 100644
+index 91c92f1..296b6af 100644
 --- a/src/libedataserver/e-source-registry.c
 +++ b/src/libedataserver/e-source-registry.c
-@@ -1738,7 +1738,19 @@ e_source_registry_init (ESourceRegistry *registry)
+@@ -1763,7 +1763,19 @@ e_source_registry_init (ESourceRegistry *registry)
  
  	g_mutex_init (&registry->priv->sources_lock);
  
diff --git a/pkgs/by-name/ev/evolution-data-server/package.nix b/pkgs/by-name/ev/evolution-data-server/package.nix
index d40ea079a6fa..6f065c216d64 100644
--- a/pkgs/by-name/ev/evolution-data-server/package.nix
+++ b/pkgs/by-name/ev/evolution-data-server/package.nix
@@ -3,6 +3,7 @@
   lib,
   buildPackages,
   fetchurl,
+  fetchpatch,
   pkg-config,
   gnome,
   _experimental-update-script-combinators,
@@ -50,7 +51,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "evolution-data-server";
-  version = "3.62.0";
+  version = "3.62.1";
 
   outputs = [
     "out"
@@ -59,13 +60,20 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "mirror://gnome/sources/evolution-data-server/${lib.versions.majorMinor finalAttrs.version}/evolution-data-server-${finalAttrs.version}.tar.xz";
-    hash = "sha256-eL6I6aUR9a/n/y42Pq3oS2It0CgmR/xXbtstT/KWLLo=";
+    hash = "sha256-t1yCNEXX0wvKeX7ukpgJ6NOJq7uNRx9orir2CXJ3nyY=";
   };
 
   patches = [
     # Avoid using wrapper function, which the hardcode gsettings
     # patch generator cannot handle.
     ./drop-tentative-settings-constructor.patch
+
+    # Follow-up patch for CVE-2026-110777 fix
+    # https://gitlab.gnome.org/GNOME/evolution-data-server/-/issues/672
+    (fetchpatch {
+      url = "https://gitlab.gnome.org/GNOME/evolution-data-server/-/commit/15b3c521dd16d6b6f822332291b33f4b4cbb2db9.patch";
+      hash = "sha256-1wicY4s6jyRcLynRSPYHIXLlE2qxHbCQi61rokJKgzU=";
+    })
   ];
 
   prePatch = ''
