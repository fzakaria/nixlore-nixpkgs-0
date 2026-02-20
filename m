From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] linux-libertine-g: rename from libertine-g, use correct version
Date: Fri, 20 Feb 2026 04:23:50 +0000
Message-ID: <492357.patch.f2d16bccd7cc@nixpkgs.nixlore.dev>
In-Reply-To: <492357@nixpkgs.nixlore.dev>
References: <492357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492357/commits/f2d16bccd7ccfc9d5091093b2757db6ec93c29e4
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../office/libreoffice/default.nix            |  4 +--
 pkgs/by-name/li/libertine-g/package.nix       | 27 -------------------
 pkgs/by-name/li/linux-libertine-g/package.nix | 27 +++++++++++++++++++
 pkgs/top-level/aliases.nix                    |  1 +
 4 files changed, 30 insertions(+), 29 deletions(-)
 delete mode 100644 pkgs/by-name/li/libertine-g/package.nix
 create mode 100644 pkgs/by-name/li/linux-libertine-g/package.nix

diff --git a/pkgs/applications/office/libreoffice/default.nix b/pkgs/applications/office/libreoffice/default.nix
index 6d176db0c832..49fc1a56eb19 100644
--- a/pkgs/applications/office/libreoffice/default.nix
+++ b/pkgs/applications/office/libreoffice/default.nix
@@ -157,7 +157,7 @@
   liberation-sans-narrow,
   liberation_ttf_v2,
   libertine,
-  libertine-g,
+  linux-libertine-g,
   noto-fonts,
   noto-fonts-lgc-plus,
   noto-fonts-cjk-sans,
@@ -206,7 +206,7 @@ let
       liberation-sans-narrow
       liberation_ttf_v2
       libertine
-      libertine-g
+      linux-libertine-g
       # Font priority issues in some tests in Still
       noto-fonts-lgc-plus
       (if variant == "fresh" then noto-fonts else (notoSubset [ "Arabic" ]))
diff --git a/pkgs/by-name/li/libertine-g/package.nix b/pkgs/by-name/li/libertine-g/package.nix
deleted file mode 100644
index 1608db181d9e..000000000000
--- a/pkgs/by-name/li/libertine-g/package.nix
+++ /dev/null
@@ -1,27 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchzip,
-}:
-
-stdenv.mkDerivation {
-  pname = "linux-libertine-g";
-  version = "2012-01-16";
-
-  src = fetchzip {
-    url = "http://www.numbertext.org/linux/e7a384790b13c29113e22e596ade9687-LinLibertineG-20120116.zip";
-    hash = "sha256-UGTB7jsI6peivCtEt96RCSi5XHCrnjCSs0Ud5bF7uxk=";
-  };
-
-  installPhase = ''
-    mkdir -p $out/share/fonts/truetype
-    cp -r *.ttf $out/share/fonts/truetype
-  '';
-
-  meta = {
-    description = "Graphite versions of Linux Libertine and Linux Biolinum font families for LibreOffice and OpenOffice.org";
-    homepage = "https://numbertext.org/linux/";
-    maintainers = [ ];
-    license = lib.licenses.ofl;
-  };
-}
diff --git a/pkgs/by-name/li/linux-libertine-g/package.nix b/pkgs/by-name/li/linux-libertine-g/package.nix
new file mode 100644
index 000000000000..fe25b5061414
--- /dev/null
+++ b/pkgs/by-name/li/linux-libertine-g/package.nix
@@ -0,0 +1,27 @@
+{
+  lib,
+  stdenv,
+  fetchzip,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "linux-libertine-g";
+  version = "20120116";
+
+  src = fetchzip {
+    url = "http://www.numbertext.org/linux/e7a384790b13c29113e22e596ade9687-LinLibertineG-${finalAttrs.version}.zip";
+    hash = "sha256-UGTB7jsI6peivCtEt96RCSi5XHCrnjCSs0Ud5bF7uxk=";
+  };
+
+  installPhase = ''
+    mkdir -p $out/share/fonts/truetype
+    cp -r *.ttf $out/share/fonts/truetype
+  '';
+
+  meta = {
+    description = "Graphite versions of Linux Libertine and Linux Biolinum font families for LibreOffice and OpenOffice.org";
+    homepage = "https://numbertext.org/linux/";
+    maintainers = [ ];
+    license = lib.licenses.ofl;
+  };
+})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 1c68c23935fc..d700395bb360 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1020,6 +1020,7 @@ mapAliases {
   libdevil = throw "libdevil has been removed, as it was unmaintained in Nixpkgs and upstream since 2017"; # Added 2025-09-16
   libdevil-nox = throw "libdevil has been removed, as it was unmaintained in Nixpkgs and upstream since 2017"; # Added 2025-09-16
   libdwarf-lite = throw "`libdwarf-lite` has been replaced by `libdwarf` as it's mostly a mirror"; # Added 2025-06-16
+  libertine-g = warnAlias "'libertine-g' has been renamed to 'linux-libertine-g'" linux-libertine-g; # Added 2026-02-20
   libevdevplus = throw "'libevdevplus' has been removed, as it was unmaintained upstream since 2021, no longer builds, and is no longer used by anything"; # Added 2025-11-02
   libfakeXinerama = warnAlias "'libfakeXinerama' has been renamed to 'libfakexinerama'" libfakexinerama; # Added 2026-02-08
   libfprint-focaltech-2808-a658 = throw "'libfprint-focaltech-2808-a658' has been removed as it was broken and upstream was taken down"; # Added 2025-11-04
