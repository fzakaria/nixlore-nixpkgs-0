From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wingpanel-indicator-ayatana: drop
Date: Wed, 14 Jan 2026 13:07:03 +0000
Message-ID: <480034.patch.709cb9c12f77@nixpkgs.nixlore.dev>
In-Reply-To: <480034@nixpkgs.nixlore.dev>
References: <480034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480034/commits/709cb9c12f771ad3bab2f0fd5663ef42ac194aba
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../fix-libapplication-dir.patch              | 13 ----
 .../wingpanel-indicator-ayatana/package.nix   | 62 -------------------
 pkgs/top-level/aliases.nix                    |  1 +
 3 files changed, 1 insertion(+), 75 deletions(-)
 delete mode 100644 pkgs/by-name/wi/wingpanel-indicator-ayatana/fix-libapplication-dir.patch
 delete mode 100644 pkgs/by-name/wi/wingpanel-indicator-ayatana/package.nix

diff --git a/pkgs/by-name/wi/wingpanel-indicator-ayatana/fix-libapplication-dir.patch b/pkgs/by-name/wi/wingpanel-indicator-ayatana/fix-libapplication-dir.patch
deleted file mode 100644
index 2d9a510b751e..000000000000
--- a/pkgs/by-name/wi/wingpanel-indicator-ayatana/fix-libapplication-dir.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/src/IndicatorFactory.vala b/src/IndicatorFactory.vala
-index 9411de0..632d83b 100644
---- a/src/IndicatorFactory.vala
-+++ b/src/IndicatorFactory.vala
-@@ -24,7 +24,7 @@ public class AyatanaCompatibility.IndicatorFactory : Object, IndicatorLoader {
-     public Gee.Collection<IndicatorIface> get_indicators () {
-         if (indicators == null) {
-             indicators = new Gee.LinkedList<IndicatorIface> ();
--            load_indicator (File.new_for_path (Constants.AYATANA_INDICATOR_DIR), "libapplication.so");
-+            load_indicator (File.new_for_path ("@indicator_application@/lib/indicators3/7/"), "libapplication.so");
-         }
- 
-         return indicators.read_only_view;
diff --git a/pkgs/by-name/wi/wingpanel-indicator-ayatana/package.nix b/pkgs/by-name/wi/wingpanel-indicator-ayatana/package.nix
deleted file mode 100644
index 9d617fa5ab0c..000000000000
--- a/pkgs/by-name/wi/wingpanel-indicator-ayatana/package.nix
+++ /dev/null
@@ -1,62 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  unstableGitUpdater,
-  replaceVars,
-  meson,
-  ninja,
-  pkg-config,
-  vala,
-  gtk3,
-  libindicator-gtk3,
-  pantheon,
-  indicator-application-gtk3,
-}:
-
-stdenv.mkDerivation {
-  pname = "wingpanel-indicator-ayatana";
-  version = "2.0.7-unstable-2023-04-18";
-
-  src = fetchFromGitHub {
-    owner = "Lafydev";
-    repo = "wingpanel-indicator-ayatana";
-    rev = "d554663b4e199d44c1f1d53b5cc39b9a775b3f1c";
-    sha256 = "sha256-dEk0exLh+TGuQt7be2YRTS2EzPD55+edR8WibthXwhI=";
-  };
-
-  patches = [
-    # Tells the indicator the path for libapplication.so
-    (replaceVars ./fix-libapplication-dir.patch {
-      indicator_application = indicator-application-gtk3;
-    })
-  ];
-
-  nativeBuildInputs = [
-    meson
-    ninja
-    pkg-config
-    vala
-  ];
-
-  buildInputs = [
-    gtk3
-    libindicator-gtk3
-    pantheon.granite
-    pantheon.wingpanel
-  ];
-
-  passthru = {
-    updateScript = unstableGitUpdater {
-      url = "https://github.com/Lafydev/wingpanel-indicator-ayatana.git";
-    };
-  };
-
-  meta = {
-    description = "Ayatana Compatibility Indicator for Wingpanel";
-    homepage = "https://github.com/Lafydev/wingpanel-indicator-ayatana";
-    license = lib.licenses.lgpl21Plus;
-    platforms = lib.platforms.linux;
-    teams = [ lib.teams.pantheon ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index d4f5aad043eb..dc0af699bf51 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1749,6 +1749,7 @@ mapAliases {
   win-pvdrivers = throw "'win-pvdrivers' has been removed as it was subject to the Xen build machine compromise (XSN-01) and has open security vulnerabilities (XSA-468)"; # Added 2025-08-29
   win-virtio = throw "'win-virtio' has been renamed to/replaced by 'virtio-win'"; # Converted to throw 2025-10-27
   wineWayland = throw "'wineWayland' has been renamed to/replaced by 'wine-wayland'"; # Converted to throw 2025-10-27
+  wingpanel-indicator-ayatana = throw "'wingpanel-indicator-ayatana' has been removed as it is archived upstream and doesn't work with pantheon 8 and onwards. Use wingpanel-indicator-namarupa instead"; # Added 2026-01-14
   winhelpcgi = throw "'winhelpcgi' has been removed as it was unmaintained upstream and broken with GCC 14"; # Added 2025-06-14
   wkhtmltopdf-bin = throw "'wkhtmltopdf-bin' has been renamed to/replaced by 'wkhtmltopdf'"; # Converted to throw 2025-10-27
   wmii_hg = throw "'wmii_hg' has been renamed to/replaced by 'wmii'"; # Converted to throw 2025-10-27
