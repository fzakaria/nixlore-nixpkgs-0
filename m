From: "Mike cm" <mikecmcleod@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qtractor: fix GTK3 GSettings schema lookup
Date: Wed, 09 Sep 2026 17:19:26 +0000
Message-ID: <561668.patch.d720bb3f1066@nixpkgs.nixlore.dev>
In-Reply-To: <561668@nixpkgs.nixlore.dev>
References: <561668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561668/commits/d720bb3f1066dc48017c3fd9fbaea61adb173c77
X-GitHub-Login: MaxwellDupre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qt/qtractor/package.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/by-name/qt/qtractor/package.nix b/pkgs/by-name/qt/qtractor/package.nix
index 360a1309f966..fb8dc65b2a2e 100644
--- a/pkgs/by-name/qt/qtractor/package.nix
+++ b/pkgs/by-name/qt/qtractor/package.nix
@@ -6,6 +6,7 @@
   dssi,
   fetchurl,
   flac,
+  gtk3,
   libjack2,
   ladspa-header,
   ladspaPlugins,
@@ -45,6 +46,16 @@ stdenv.mkDerivation (finalAttrs: {
     qt6.wrapQtAppsHook
   ];
 
+  # Qt's GTK3 file chooser uses GSettings. GTK3's GSettings schemas
+  # are installed below share/gsettings-schemas, which is not otherwise
+  # exposed to the wrapped Qt application.
+  qtWrapperArgs = [
+    "--suffix"
+    "XDG_DATA_DIRS"
+    ":"
+    "${gtk3}/share/gsettings-schemas/${gtk3.name}"
+  ];
+
   buildInputs = [
     alsa-lib
     aubio
