From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 35/44] i3status: migrate to by-name
Date: Wed, 18 Feb 2026 16:33:22 +0000
Message-ID: <491803.patch.80e40178662f@nixpkgs.nixlore.dev>
In-Reply-To: <491803@nixpkgs.nixlore.dev>
References: <491803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491803/commits/80e40178662f626183316e1b337434d0090d0b18
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../window-managers/i3/status.nix             | 57 -------------------
 pkgs/by-name/i3/i3status/package.nix          | 57 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 57 insertions(+), 59 deletions(-)
 delete mode 100644 pkgs/applications/window-managers/i3/status.nix
 create mode 100644 pkgs/by-name/i3/i3status/package.nix

diff --git a/pkgs/applications/window-managers/i3/status.nix b/pkgs/applications/window-managers/i3/status.nix
deleted file mode 100644
index 48522e770e78..000000000000
--- a/pkgs/applications/window-managers/i3/status.nix
+++ /dev/null
@@ -1,57 +0,0 @@
-{
-  fetchurl,
-  lib,
-  stdenv,
-  libconfuse,
-  yajl,
-  alsa-lib,
-  libpulseaudio,
-  libnl,
-  meson,
-  ninja,
-  perl,
-  pkg-config,
-  asciidoc,
-  xmlto,
-  docbook_xml_dtd_45,
-  docbook_xsl,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "i3status";
-  version = "2.15";
-
-  src = fetchurl {
-    url = "https://i3wm.org/i3status/i3status-${version}.tar.xz";
-    sha256 = "sha256-bGf1LK5PE533ZK0cxzZWK+D5d1B5G8IStT80wG6vIgU=";
-  };
-
-  separateDebugInfo = true;
-  nativeBuildInputs = [
-    meson
-    ninja
-    perl
-    pkg-config
-    asciidoc
-    xmlto
-    docbook_xml_dtd_45
-    docbook_xsl
-  ];
-  buildInputs = [
-    libconfuse
-    yajl
-    alsa-lib
-    libpulseaudio
-    libnl
-  ];
-
-  meta = {
-    description = "Generates a status line for i3bar, dzen2, xmobar or lemonbar";
-    homepage = "https://i3wm.org";
-    maintainers = with lib.maintainers; [ stapelberg ];
-    license = lib.licenses.bsd3;
-    platforms = lib.platforms.all;
-    mainProgram = "i3status";
-  };
-
-}
diff --git a/pkgs/by-name/i3/i3status/package.nix b/pkgs/by-name/i3/i3status/package.nix
new file mode 100644
index 000000000000..48522e770e78
--- /dev/null
+++ b/pkgs/by-name/i3/i3status/package.nix
@@ -0,0 +1,57 @@
+{
+  fetchurl,
+  lib,
+  stdenv,
+  libconfuse,
+  yajl,
+  alsa-lib,
+  libpulseaudio,
+  libnl,
+  meson,
+  ninja,
+  perl,
+  pkg-config,
+  asciidoc,
+  xmlto,
+  docbook_xml_dtd_45,
+  docbook_xsl,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "i3status";
+  version = "2.15";
+
+  src = fetchurl {
+    url = "https://i3wm.org/i3status/i3status-${version}.tar.xz";
+    sha256 = "sha256-bGf1LK5PE533ZK0cxzZWK+D5d1B5G8IStT80wG6vIgU=";
+  };
+
+  separateDebugInfo = true;
+  nativeBuildInputs = [
+    meson
+    ninja
+    perl
+    pkg-config
+    asciidoc
+    xmlto
+    docbook_xml_dtd_45
+    docbook_xsl
+  ];
+  buildInputs = [
+    libconfuse
+    yajl
+    alsa-lib
+    libpulseaudio
+    libnl
+  ];
+
+  meta = {
+    description = "Generates a status line for i3bar, dzen2, xmobar or lemonbar";
+    homepage = "https://i3wm.org";
+    maintainers = with lib.maintainers; [ stapelberg ];
+    license = lib.licenses.bsd3;
+    platforms = lib.platforms.all;
+    mainProgram = "i3status";
+  };
+
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6a8822057915..29161c368e8f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9505,8 +9505,6 @@ with pkgs;
 
   sway-contrib = recurseIntoAttrs (callPackages ../applications/misc/sway-contrib { });
 
-  i3status = callPackage ../applications/window-managers/i3/status.nix { };
-
   i3wsr = callPackage ../applications/window-managers/i3/wsr.nix { };
 
   i3-wk-switch = callPackage ../applications/window-managers/i3/wk-switch.nix { };
