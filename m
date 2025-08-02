From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 49/59] zombietrackergps: drop
Date: Sat, 02 Aug 2025 07:02:46 +0000
Message-ID: <430298.patch.04da94cb38f4@nixpkgs.nixlore.dev>
In-Reply-To: <430298@nixpkgs.nixlore.dev>
References: <430298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430298/commits/04da94cb38f40e240913738bd96eae01f92fb3ef
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream is dead, not ported to Qt6.
---
 pkgs/by-name/zo/zombietrackergps/package.nix | 56 --------------------
 pkgs/top-level/aliases.nix                   |  1 +
 2 files changed, 1 insertion(+), 56 deletions(-)
 delete mode 100644 pkgs/by-name/zo/zombietrackergps/package.nix

diff --git a/pkgs/by-name/zo/zombietrackergps/package.nix b/pkgs/by-name/zo/zombietrackergps/package.nix
deleted file mode 100644
index 46660eef0d97..000000000000
--- a/pkgs/by-name/zo/zombietrackergps/package.nix
+++ /dev/null
@@ -1,56 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitLab,
-  gitUpdater,
-  cmake,
-  libsForQt5,
-}:
-stdenv.mkDerivation {
-  pname = "zombietrackergps";
-  version = "1.15";
-
-  src = fetchFromGitLab {
-    owner = "ldutils-projects";
-    repo = "zombietrackergps";
-    # latest revision is not tagged upstream, use commit sha in the meantime
-    #rev = "v_${version}";
-    rev = "cc75d5744965cc6973323f5bb77f00b0b0153dce";
-    hash = "sha256-z/LFNRFdQQFxEWyAjcuGezRbTsv8z6Q6fK8NLjP4HNM=";
-  };
-
-  buildInputs = with libsForQt5; [
-    marble.dev
-    qtbase
-    qtcharts
-    qtsvg
-    qtwebengine
-    ldutils
-  ];
-
-  nativeBuildInputs = [
-    cmake
-    libsForQt5.wrapQtAppsHook
-  ];
-
-  preConfigure = ''
-    export LANG=en_US.UTF-8
-  '';
-
-  cmakeFlags = [
-    "-DLDUTILS_ROOT=${libsForQt5.ldutils}"
-  ];
-
-  passthru.updateScript = gitUpdater {
-    rev-prefix = "v_";
-  };
-
-  meta = {
-    description = "GPS track manager for Qt using KDE Marble maps";
-    homepage = "https://www.zombietrackergps.net/ztgps/";
-    changelog = "https://www.zombietrackergps.net/ztgps/history.html";
-    license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ sohalt ];
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 3939c09cdc61..8ddfc146e531 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2291,6 +2291,7 @@ mapAliases {
   zimlib = throw "'zimlib' has been removed because it was an outdated and unused version of 'libzim'"; # Added 2025-03-07
   zinc = zincsearch; # Added 2023-05-28
   zint = zint-qt; # Added 2025-05-15
+  zombietrackergps = throw "'zombietrackergps' has been dropped, as it depends on KDE Gear 5 and is unmaintained"; # Added 2025-08-20
   zplugin = throw "'zplugin' has been renamed to/replaced by 'zinit'"; # Converted to throw 2024-10-17
   zk-shell = throw "zk-shell has been removed as it was broken and unmaintained"; # Added 2024-08-10
   zkg = throw "'zkg' has been replaced by 'zeek'";
