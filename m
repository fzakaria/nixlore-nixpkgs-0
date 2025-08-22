From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/14] libsForQt5.kpeoplevcard: drop
Date: Fri, 22 Aug 2025 08:03:23 +0000
Message-ID: <435812.patch.ef013d7b426e@nixpkgs.nixlore.dev>
In-Reply-To: <435812@nixpkgs.nixlore.dev>
References: <435812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435812/commits/ef013d7b426e6919e40cacd054c9f6ad318db3ec
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/kpeoplevcard/default.nix        | 42 -------------------
 pkgs/top-level/qt5-packages.nix               |  2 -
 2 files changed, 44 deletions(-)
 delete mode 100644 pkgs/development/libraries/kpeoplevcard/default.nix

diff --git a/pkgs/development/libraries/kpeoplevcard/default.nix b/pkgs/development/libraries/kpeoplevcard/default.nix
deleted file mode 100644
index 834556e3e1ca..000000000000
--- a/pkgs/development/libraries/kpeoplevcard/default.nix
+++ /dev/null
@@ -1,42 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchurl,
-  cmake,
-  pkg-config,
-  wrapQtAppsHook,
-  extra-cmake-modules,
-  kcoreaddons,
-  kpeople,
-  kcontacts,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "kpeoplevcard";
-  version = "0.1";
-
-  src = fetchurl {
-    url = "mirror://kde/stable/kpeoplevcard/${finalAttrs.version}/kpeoplevcard-${finalAttrs.version}.tar.xz";
-    sha256 = "1hv3fq5k0pps1wdvq9r1zjnr0nxf8qc3vwsnzh9jpvdy79ddzrcd";
-  };
-
-  buildInputs = [
-    kcoreaddons
-    kpeople
-    kcontacts
-  ];
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-    wrapQtAppsHook
-    extra-cmake-modules
-  ];
-
-  meta = with lib; {
-    description = "Pulseaudio bindings for Qt";
-    homepage = "https://github.com/KDE/kpeoplevcard";
-    license = with licenses; [ lgpl2 ];
-    maintainers = with maintainers; [ doronbehar ];
-  };
-})
diff --git a/pkgs/top-level/qt5-packages.nix b/pkgs/top-level/qt5-packages.nix
index fa1d67e1b997..e1eb16e5f244 100644
--- a/pkgs/top-level/qt5-packages.nix
+++ b/pkgs/top-level/qt5-packages.nix
@@ -99,8 +99,6 @@ makeScopeWithSplicing' {
 
         kproperty = callPackage ../development/libraries/kproperty { };
 
-        kpeoplevcard = callPackage ../development/libraries/kpeoplevcard { };
-
         kquickimageedit = callPackage ../development/libraries/kquickimageedit/0.3.0.nix { };
 
         kuserfeedback = callPackage ../development/libraries/kuserfeedback { };
