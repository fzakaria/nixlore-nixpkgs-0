From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 39/44] rsibreak: 0.12.13 -> 0.13, build with Qt6
Date: Sun, 26 Apr 2026 12:57:10 +0000
Message-ID: <513691.patch.60b3107e72a2@nixpkgs.nixlore.dev>
In-Reply-To: <513691@nixpkgs.nixlore.dev>
References: <513691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513691/commits/60b3107e72a2d260acada90b645b7627b0f56d37
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/rsibreak/default.nix | 10 +++++++---
 pkgs/top-level/all-packages.nix             |  2 +-
 2 files changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/misc/rsibreak/default.nix b/pkgs/applications/misc/rsibreak/default.nix
index eaf712c54871..8e8594c63520 100644
--- a/pkgs/applications/misc/rsibreak/default.nix
+++ b/pkgs/applications/misc/rsibreak/default.nix
@@ -2,26 +2,29 @@
   fetchurl,
   lib,
   stdenv,
+  cmake,
   extra-cmake-modules,
   kdoctools,
   wrapQtAppsHook,
   knotifyconfig,
   kidletime,
   kwindowsystem,
+  kstatusnotifieritem,
   ktextwidgets,
   kcrash,
 }:
 
 stdenv.mkDerivation rec {
   pname = "rsibreak";
-  version = "0.12.13";
+  version = "0.13.0";
 
   src = fetchurl {
-    url = "mirror://kde/stable/rsibreak/${version}/rsibreak-${version}.tar.xz";
-    sha256 = "N0C+f788fq5yotSC54H2K4WDc6PnGi8Nh/vXL4v0fxo=";
+    url = "mirror://kde/stable/rsibreak/${lib.versions.majorMinor version}/rsibreak-${version}.tar.xz";
+    hash = "sha256-arLOCcV9D+UXgwjqlfh9675VrpjPs3QkkireJZO60SA=";
   };
 
   nativeBuildInputs = [
+    cmake
     extra-cmake-modules
     kdoctools
     wrapQtAppsHook
@@ -30,6 +33,7 @@ stdenv.mkDerivation rec {
     knotifyconfig
     kidletime
     kwindowsystem
+    kstatusnotifieritem
     ktextwidgets
     kcrash
   ];
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4299a06ceacb..55e2cb7319de 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3245,7 +3245,7 @@ with pkgs;
     lua = lua5_4;
   };
 
-  rsibreak = libsForQt5.callPackage ../applications/misc/rsibreak { };
+  rsibreak = kdePackages.callPackage ../applications/misc/rsibreak { };
 
   rubocop = rubyPackages.rubocop;
 
