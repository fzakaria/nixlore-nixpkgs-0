From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] liblastfm-vambrose: rename from liblastfmSF
Date: Sun, 08 Feb 2026 21:09:01 +0000
Message-ID: <488486.patch.25c8bd3dc217@nixpkgs.nixlore.dev>
In-Reply-To: <488486@nixpkgs.nixlore.dev>
References: <488486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488486/commits/25c8bd3dc217eeca1d04588fb79f96777bd8bbc4
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LastFM has an official "liblastfm" library.
liblastfmSF was called this way probably due to be hosted on
SourceForge, i don't think that is a good way to distinguish the
packages. It also doesn't fit the package naming conventions.
The developer is called Vikram Ambrose, username vambrose, so liblastfm-vambrose.
---
 .../by-name/li/liblastfm-vambrose/package.nix | 31 +++++++++++++++++++
 pkgs/by-name/li/liblastfmSF/package.nix       | 31 -------------------
 pkgs/by-name/pr/pragha/package.nix            |  4 +--
 pkgs/top-level/aliases.nix                    |  1 +
 4 files changed, 34 insertions(+), 33 deletions(-)
 create mode 100644 pkgs/by-name/li/liblastfm-vambrose/package.nix
 delete mode 100644 pkgs/by-name/li/liblastfmSF/package.nix

diff --git a/pkgs/by-name/li/liblastfm-vambrose/package.nix b/pkgs/by-name/li/liblastfm-vambrose/package.nix
new file mode 100644
index 000000000000..5591abee5e4a
--- /dev/null
+++ b/pkgs/by-name/li/liblastfm-vambrose/package.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  pkg-config,
+  curl,
+  openssl,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "liblastfm-vambrose";
+  version = "0.5";
+
+  nativeBuildInputs = [ pkg-config ];
+
+  propagatedBuildInputs = [
+    curl
+    openssl
+  ];
+
+  src = fetchurl {
+    url = "mirror://sourceforge/liblastfm/libclastfm-${finalAttrs.version}.tar.gz";
+    sha256 = "0hpfflvfx6r4vvsbvdc564gkby8kr07p8ma7hgpxiy2pnlbpian9";
+  };
+
+  meta = {
+    homepage = "https://liblastfm.sourceforge.net";
+    description = "Unofficial C lastfm library";
+    license = lib.licenses.gpl3;
+  };
+})
diff --git a/pkgs/by-name/li/liblastfmSF/package.nix b/pkgs/by-name/li/liblastfmSF/package.nix
deleted file mode 100644
index 9a5cd7e77f63..000000000000
--- a/pkgs/by-name/li/liblastfmSF/package.nix
+++ /dev/null
@@ -1,31 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  pkg-config,
-  curl,
-  openssl,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "liblastfm-SF";
-  version = "0.5";
-
-  nativeBuildInputs = [ pkg-config ];
-
-  propagatedBuildInputs = [
-    curl
-    openssl
-  ];
-
-  src = fetchurl {
-    url = "mirror://sourceforge/liblastfm/libclastfm-${finalAttrs.version}.tar.gz";
-    sha256 = "0hpfflvfx6r4vvsbvdc564gkby8kr07p8ma7hgpxiy2pnlbpian9";
-  };
-
-  meta = {
-    homepage = "https://liblastfm.sourceforge.net";
-    description = "Unofficial C lastfm library";
-    license = lib.licenses.gpl3;
-  };
-})
diff --git a/pkgs/by-name/pr/pragha/package.nix b/pkgs/by-name/pr/pragha/package.nix
index 7ea647aeec8a..e4d45b2e43c1 100644
--- a/pkgs/by-name/pr/pragha/package.nix
+++ b/pkgs/by-name/pr/pragha/package.nix
@@ -20,7 +20,7 @@
   withGstPlugins ? true,
   glyr,
   withGlyr ? true,
-  liblastfmSF,
+  liblastfm-vambrose,
   withLastfm ? true,
   libcdio-paranoia,
   withCD ? true,
@@ -93,7 +93,7 @@ stdenv.mkDerivation (finalAttrs: {
     ++ lib.optional withGudev libgudev
     ++ lib.optional withKeybinder keybinder3
     ++ lib.optional withLibnotify libnotify
-    ++ lib.optional withLastfm liblastfmSF
+    ++ lib.optional withLastfm liblastfm-vambrose
     ++ lib.optional withGlyr glyr
     ++ lib.optional withLibsoup libsoup_2_4
     ++ lib.optional withMtp libmtp
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index f317475a41b1..34b3fff7d0eb 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1002,6 +1002,7 @@ mapAliases {
   libkkc = throw "'libkkc' has been removed due to lack of maintenance. Consider using anthy instead"; # Added 2025-08-28
   libkkc-data = throw "'libkkc-data' has been removed as it depended on libkkc which was removed"; # Added 2025-08-28
   libLAS = liblas; # Added 2026-02-08
+  liblastfmSF = warnAlias "'liblastfmSF' has been renamed to 'liblastfm-vambrose'" liblastfm-vambrose; # Added 2026-02-08
   liblinphone = throw "'liblinphone' has been moved to 'linphonePackages.liblinphone'"; # Added 2025-09-20
   libmesode = throw "'libmesode' has been removed because it was deprecated and archived upstream. Consider using 'libstrophe' instead"; # Added 2026-01-15
   libmp3splt = throw "'libmp3splt' has been removed due to lack of maintenance upstream."; # Added 2025-05-17
