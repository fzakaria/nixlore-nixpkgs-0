From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 52/59] applet-window-buttons: drop
Date: Sat, 02 Aug 2025 07:02:49 +0000
Message-ID: <430298.patch.dd94d15f9387@nixpkgs.nixlore.dev>
In-Reply-To: <430298@nixpkgs.nixlore.dev>
References: <430298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430298/commits/dd94d15f938795853d60e442d7f695920d4c3842
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not ported to Plasma 6.
---
 .../applet-window-buttons/default.nix         | 51 -------------------
 pkgs/top-level/qt5-packages.nix               |  2 -
 2 files changed, 53 deletions(-)
 delete mode 100644 pkgs/development/libraries/applet-window-buttons/default.nix

diff --git a/pkgs/development/libraries/applet-window-buttons/default.nix b/pkgs/development/libraries/applet-window-buttons/default.nix
deleted file mode 100644
index ed67ddd197af..000000000000
--- a/pkgs/development/libraries/applet-window-buttons/default.nix
+++ /dev/null
@@ -1,51 +0,0 @@
-{
-  lib,
-  mkDerivation,
-  fetchFromGitHub,
-  fetchpatch,
-  cmake,
-  extra-cmake-modules,
-  kcoreaddons,
-  kdeclarative,
-  kdecoration,
-  plasma-framework,
-}:
-
-mkDerivation rec {
-  pname = "applet-window-buttons";
-  version = "0.11.1";
-
-  src = fetchFromGitHub {
-    owner = "psifidotos";
-    repo = "applet-window-buttons";
-    rev = version;
-    hash = "sha256-Qww/22bEmjuq+R3o0UDcS6U+34qjaeSEy+g681/hcfE=";
-  };
-
-  patches = [
-    # FIXME: cherry-pick Plasma 5.27 build fix, remove for next release
-    (fetchpatch {
-      url = "https://github.com/psifidotos/applet-window-buttons/commit/924994e10402921bf22fefc099bca2914989081c.diff";
-      hash = "sha256-4ErqmkIbkvKwns50LhI8Et1EMyvrXYcNRL1rXCxau2w=";
-    })
-  ];
-
-  nativeBuildInputs = [
-    cmake
-    extra-cmake-modules
-  ];
-
-  buildInputs = [
-    kcoreaddons
-    kdeclarative
-    kdecoration
-    plasma-framework
-  ];
-
-  meta = with lib; {
-    description = "Plasma 5 applet in order to show window buttons in your panels";
-    homepage = "https://github.com/psifidotos/applet-window-buttons";
-    license = licenses.gpl2Plus;
-    maintainers = with maintainers; [ dotlambda ];
-  };
-}
diff --git a/pkgs/top-level/qt5-packages.nix b/pkgs/top-level/qt5-packages.nix
index 31659dc93ad8..39b52bc9257a 100644
--- a/pkgs/top-level/qt5-packages.nix
+++ b/pkgs/top-level/qt5-packages.nix
@@ -106,8 +106,6 @@ makeScopeWithSplicing' {
 
         accounts-qt = callPackage ../development/libraries/accounts-qt { };
 
-        applet-window-buttons = callPackage ../development/libraries/applet-window-buttons { };
-
         appstream-qt = callPackage ../development/libraries/appstream/qt.nix { };
 
         dxflib = callPackage ../development/libraries/dxflib { };
