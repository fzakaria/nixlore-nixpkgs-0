From: "Aaron Bieber" <aaron@bolddaemon.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gajim: switch to libspelling for spell checking
Date: Wed, 01 Oct 2025 13:36:11 +0000
Message-ID: <447737.patch.95e9a5656528@nixpkgs.nixlore.dev>
In-Reply-To: <447737@nixpkgs.nixlore.dev>
References: <447737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447737/commits/95e9a565652829a5f1bf0fa76772d86b350c3fb7
X-GitHub-Login: qbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Enable tests
---
 .../instant-messengers/gajim/default.nix      | 34 +++++++------------
 1 file changed, 12 insertions(+), 22 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/gajim/default.nix b/pkgs/applications/networking/instant-messengers/gajim/default.nix
index ca597422b8c0..943dc7cbba3d 100644
--- a/pkgs/applications/networking/instant-messengers/gajim/default.nix
+++ b/pkgs/applications/networking/instant-messengers/gajim/default.nix
@@ -2,7 +2,7 @@
   lib,
   fetchFromGitLab,
   gettext,
-  wrapGAppsHook3,
+  wrapGAppsHook4,
 
   # Native dependencies
   python3,
@@ -13,10 +13,6 @@
   glib-networking,
   libadwaita,
 
-  # Test dependencies
-  xvfb-run,
-  dbus,
-
   # Optional dependencies
   enableJingle ? true,
   farstream,
@@ -31,11 +27,11 @@
   enableRST ? true,
   docutils,
   enableSpelling ? true,
-  gspell,
+  libspelling,
   enableUPnP ? true,
   gupnp-igd,
   enableAppIndicator ? true,
-  libappindicator-gtk3,
+  libappindicator,
   enableSoundNotifications ? true,
   gsound,
   extraPythonPackages ? ps: [ ],
@@ -70,14 +66,14 @@ python3.pkgs.buildPythonApplication rec {
     libnice
   ]
   ++ lib.optional enableSecrets libsecret
-  ++ lib.optional enableSpelling gspell
+  ++ lib.optional enableSpelling libspelling
   ++ lib.optional enableUPnP gupnp-igd
-  ++ lib.optional enableAppIndicator libappindicator-gtk3
+  ++ lib.optional enableAppIndicator libappindicator
   ++ lib.optional enableSoundNotifications gsound;
 
   nativeBuildInputs = [
     gettext
-    wrapGAppsHook3
+    wrapGAppsHook4
     gobject-introspection
     libadwaita
   ];
@@ -112,6 +108,9 @@ python3.pkgs.buildPythonApplication rec {
       qrcode
       sqlalchemy
       emoji
+
+      gobject-introspection
+      libadwaita
     ]
     ++ lib.optionals enableE2E [
       pycrypto
@@ -121,23 +120,14 @@ python3.pkgs.buildPythonApplication rec {
     ++ extraPythonPackages python3.pkgs;
 
   nativeCheckInputs = [
-    xvfb-run
-    dbus
+    gobject-introspection
+    libadwaita
   ];
 
   checkPhase = ''
-    xvfb-run dbus-run-session \
-      --config-file=${dbus}/share/dbus-1/session.conf \
-      ${python3.interpreter} -m unittest discover -s test/gui -v
-    ${python3.interpreter} -m unittest discover -s test/common -v
+    ${python3.interpreter} -m unittest discover -s test -v
   '';
 
-  # test are broken in 1.7.3, 1.8.0
-  doCheck = false;
-
-  # necessary for wrapGAppsHook3
-  strictDeps = false;
-
   meta = {
     homepage = "http://gajim.org/";
     description = "Jabber client written in PyGTK";
