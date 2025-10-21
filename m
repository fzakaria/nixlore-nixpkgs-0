From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/32] qmidinet: modernize, move to by-name/
Date: Tue, 21 Oct 2025 00:10:25 +0000
Message-ID: <454032.patch.f4ec3db3f4ff@nixpkgs.nixlore.dev>
In-Reply-To: <454032@nixpkgs.nixlore.dev>
References: <454032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454032/commits/f4ec3db3f4ffbe83f3fe99f814a2f4141d96d099
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/qmidinet/default.nix | 40 -------------------
 pkgs/by-name/qm/qmidinet/package.nix         | 42 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  2 -
 3 files changed, 42 insertions(+), 42 deletions(-)
 delete mode 100644 pkgs/applications/audio/qmidinet/default.nix
 create mode 100644 pkgs/by-name/qm/qmidinet/package.nix

diff --git a/pkgs/applications/audio/qmidinet/default.nix b/pkgs/applications/audio/qmidinet/default.nix
deleted file mode 100644
index 782ddc613260..000000000000
--- a/pkgs/applications/audio/qmidinet/default.nix
+++ /dev/null
@@ -1,40 +0,0 @@
-{
-  mkDerivation,
-  lib,
-  fetchurl,
-  pkg-config,
-  qtbase,
-  qttools,
-  alsa-lib,
-  libjack2,
-}:
-
-mkDerivation rec {
-  version = "0.9.4";
-  pname = "qmidinet";
-
-  src = fetchurl {
-    url = "mirror://sourceforge/qmidinet/${pname}-${version}.tar.gz";
-    sha256 = "sha256-7Ui4kUgYgpPVAaaINrd6WGZoYon5UuHszGVaHafb/p0=";
-  };
-
-  hardeningDisable = [ "format" ];
-
-  buildInputs = [
-    qtbase
-    qttools
-    alsa-lib
-    libjack2
-  ];
-
-  nativeBuildInputs = [ pkg-config ];
-
-  meta = with lib; {
-    description = "MIDI network gateway application that sends and receives MIDI data (ALSA Sequencer and/or JACK MIDI) over the network";
-    mainProgram = "qmidinet";
-    homepage = "http://qmidinet.sourceforge.net/";
-    license = licenses.gpl2Plus;
-    maintainers = [ maintainers.magnetophon ];
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/by-name/qm/qmidinet/package.nix b/pkgs/by-name/qm/qmidinet/package.nix
new file mode 100644
index 000000000000..ba981125e1ac
--- /dev/null
+++ b/pkgs/by-name/qm/qmidinet/package.nix
@@ -0,0 +1,42 @@
+{
+  stdenv,
+  lib,
+  fetchurl,
+  pkg-config,
+  alsa-lib,
+  libjack2,
+  libsForQt5,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  version = "0.9.4";
+  pname = "qmidinet";
+
+  src = fetchurl {
+    url = "mirror://sourceforge/qmidinet/qmidinet-${finalAttrs.version}.tar.gz";
+    sha256 = "sha256-7Ui4kUgYgpPVAaaINrd6WGZoYon5UuHszGVaHafb/p0=";
+  };
+
+  hardeningDisable = [ "format" ];
+
+  buildInputs = [
+    libsForQt5.qtbase
+    libsForQt5.qttools
+    alsa-lib
+    libjack2
+  ];
+
+  nativeBuildInputs = [
+    pkg-config
+    libsForQt5.wrapQtAppsHook
+  ];
+
+  meta = {
+    description = "MIDI network gateway application that sends and receives MIDI data (ALSA Sequencer and/or JACK MIDI) over the network";
+    mainProgram = "qmidinet";
+    homepage = "http://qmidinet.sourceforge.net/";
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ magnetophon ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a820d305ac35..575e54cfa88f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12218,8 +12218,6 @@ with pkgs;
   qmplay2-qt5 = qmplay2.override { qtVersion = "5"; };
   qmplay2-qt6 = qmplay2.override { qtVersion = "6"; };
 
-  qmidinet = libsForQt5.callPackage ../applications/audio/qmidinet { };
-
   qnotero = libsForQt5.callPackage ../applications/office/qnotero { };
 
   qsampler = libsForQt5.callPackage ../applications/audio/qsampler { };
