From: "Luna Nova" <git@lunnova.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/14] apmplanner2: drop, depends on insecure&unmaintained qtwebkit
Date: Sun, 26 Apr 2026 19:19:45 +0000
Message-ID: <513769.patch.daaf1c7d6d1f@nixpkgs.nixlore.dev>
In-Reply-To: <513769@nixpkgs.nixlore.dev>
References: <513769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513769/commits/daaf1c7d6d1fd57c22d9ddfe54467278002b632e
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/robotics/apmplanner2/default.nix  | 73 -------------------
 pkgs/top-level/aliases.nix                    |  1 +
 pkgs/top-level/all-packages.nix               |  4 -
 3 files changed, 1 insertion(+), 77 deletions(-)
 delete mode 100644 pkgs/applications/science/robotics/apmplanner2/default.nix

diff --git a/pkgs/applications/science/robotics/apmplanner2/default.nix b/pkgs/applications/science/robotics/apmplanner2/default.nix
deleted file mode 100644
index 50fa1c2a3e22..000000000000
--- a/pkgs/applications/science/robotics/apmplanner2/default.nix
+++ /dev/null
@@ -1,73 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  qmake,
-  wrapQtAppsHook,
-  qtbase,
-  qtscript,
-  qtwebkit,
-  qtserialport,
-  qtsvg,
-  qtdeclarative,
-  qtquickcontrols2,
-  alsa-lib,
-  libsndfile,
-  flite,
-  openssl,
-  udev,
-  SDL2,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "apmplanner2";
-  version = "2.0.28";
-
-  src = fetchFromGitHub {
-    owner = "ArduPilot";
-    repo = "apm_planner";
-    rev = version;
-    sha256 = "0wvbfjnnf7sh6fpgw8gimh5hgzywj3nwrgr80r782f5gayd3v2l1";
-  };
-
-  nativeBuildInputs = [
-    qmake
-    wrapQtAppsHook
-  ];
-
-  buildInputs = [
-    alsa-lib
-    libsndfile
-    flite
-    openssl
-    udev
-    SDL2
-    qtbase
-    qtscript
-    qtwebkit
-    qtserialport
-    qtsvg
-    qtdeclarative
-    qtquickcontrols2
-  ];
-
-  qmakeFlags = [ "apm_planner.pro" ];
-
-  # this ugly hack is necessary, as `bin/apmplanner2` needs the contents of `share/APMPlanner2` inside of `bin/`
-  preFixup = ''
-    ln --relative --symbolic $out/share/APMPlanner2/* $out/bin/
-    substituteInPlace $out/share/applications/apmplanner2.desktop \
-      --replace /usr $out
-  '';
-
-  meta = {
-    description = "Ground station software for autonomous vehicles";
-    longDescription = ''
-      A GUI ground control station for autonomous vehicles using the MAVLink protocol.
-      Includes support for the APM and PX4 based controllers.
-    '';
-    homepage = "https://ardupilot.org/planner2/";
-    license = lib.licenses.gpl3;
-    maintainers = with lib.maintainers; [ wucke13 ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 79a589b409e4..27e810b8cb63 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -309,6 +309,7 @@ mapAliases {
   apacheAnt = throw "'apacheAnt' has been renamed to/replaced by 'ant'"; # Converted to throw 2025-10-27
   apacheKafka_3_7 = throw "apacheKafka_2_8 through _3_8 have been removed from nixpkgs as outdated"; # Added 2025-09-27
   apacheKafka_3_8 = throw "apacheKafka_2_8 through _3_8 have been removed from nixpkgs as outdated"; # Added 2025-09-27
+  apmplanner2 = throw "'apmplanner2' has been removed as it depends on insecure&unmaintained qtwebkit"; # Added 2026-04-26
   apple-sdk_11 = throw "apple-sdk_11 was removed as Nixpkgs no longer supports macOS 11; see the 25.11 release notes"; # Added 2025-05-10
   apple-sdk_12 = throw "apple-sdk_12 was removed as Nixpkgs no longer supports macOS 12; see the 25.11 release notes"; # Added 2025-05-10
   apple-sdk_13 = throw "apple-sdk_13 was removed as Nixpkgs no longer supports macOS 13; see the 25.11 release notes"; # Added 2025-05-10
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 69b4353a2317..c37c0603f037 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11693,10 +11693,6 @@ with pkgs;
     }
   );
 
-  ### SCIENCE/ROBOTICS
-
-  apmplanner2 = libsForQt5.callPackage ../applications/science/robotics/apmplanner2 { };
-
   ### MISC
 
   antimicrox = libsForQt5.callPackage ../tools/misc/antimicrox { };
