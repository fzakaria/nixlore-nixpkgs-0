From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] quadprogpp: rename from QuadProgpp
Date: Thu, 12 Feb 2026 04:17:56 +0000
Message-ID: <489663.patch.1a6916b69a7e@nixpkgs.nixlore.dev>
In-Reply-To: <489663@nixpkgs.nixlore.dev>
References: <489663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489663/commits/1a6916b69a7e780818733e93be1c7b67921a2a4e
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fit attrname to pname
---
 pkgs/by-name/qu/QuadProgpp/package.nix        | 34 -------------------
 pkgs/by-name/qu/quadprogpp/package.nix        | 34 +++++++++++++++++++
 .../haskell-modules/hackage-packages.nix      |  2 +-
 pkgs/top-level/aliases.nix                    |  1 +
 4 files changed, 36 insertions(+), 35 deletions(-)
 delete mode 100644 pkgs/by-name/qu/QuadProgpp/package.nix
 create mode 100644 pkgs/by-name/qu/quadprogpp/package.nix

diff --git a/pkgs/by-name/qu/QuadProgpp/package.nix b/pkgs/by-name/qu/QuadProgpp/package.nix
deleted file mode 100644
index 50861e076df6..000000000000
--- a/pkgs/by-name/qu/QuadProgpp/package.nix
+++ /dev/null
@@ -1,34 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-}:
-
-stdenv.mkDerivation {
-  pname = "quadprogpp";
-  version = "1.2.2-unstable-2025-12-03";
-
-  src = fetchFromGitHub {
-    owner = "liuq";
-    repo = "QuadProgpp";
-    rev = "0c25447365c980876fdc395f55d60300a5e5793c";
-    hash = "sha256-yXKctOTBbUNiSM2j7hKfSvd1i7FH7kcgP990DXVkrRY=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-  ];
-
-  meta = {
-    description = "C++ library for Quadratic Programming";
-    longDescription = ''
-      QuadProg++ is a C++ library for Quadratic Programming which implements
-      the Goldfarb-Idnani active-set dual method.
-    '';
-    homepage = "https://github.com/liuq/QuadProgpp";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ wegank ];
-    platforms = lib.platforms.all;
-  };
-}
diff --git a/pkgs/by-name/qu/quadprogpp/package.nix b/pkgs/by-name/qu/quadprogpp/package.nix
new file mode 100644
index 000000000000..50861e076df6
--- /dev/null
+++ b/pkgs/by-name/qu/quadprogpp/package.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+}:
+
+stdenv.mkDerivation {
+  pname = "quadprogpp";
+  version = "1.2.2-unstable-2025-12-03";
+
+  src = fetchFromGitHub {
+    owner = "liuq";
+    repo = "QuadProgpp";
+    rev = "0c25447365c980876fdc395f55d60300a5e5793c";
+    hash = "sha256-yXKctOTBbUNiSM2j7hKfSvd1i7FH7kcgP990DXVkrRY=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+  ];
+
+  meta = {
+    description = "C++ library for Quadratic Programming";
+    longDescription = ''
+      QuadProg++ is a C++ library for Quadratic Programming which implements
+      the Goldfarb-Idnani active-set dual method.
+    '';
+    homepage = "https://github.com/liuq/QuadProgpp";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ wegank ];
+    platforms = lib.platforms.all;
+  };
+}
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index 028dae8f8bfb..fac1c4325b9a 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -342110,7 +342110,7 @@ self: {
       description = "Bindings to the QuadProg++ quadratic programming library";
       license = lib.licenses.bsd3;
     }
-  ) { quadprogpp = null; };
+  ) { inherit (pkgs) quadprogpp; };
 
   hmatrix-repa = callPackage (
     {
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 39e674b6a9e5..9ba78dd9f0c9 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1699,6 +1699,7 @@ mapAliases {
   qt-video-wlr = throw "'qt-video-wlr' has been removed, as it depends on KDE Gear 5, which has reached EOL"; # Added 2025-08-20
   qtchan = throw "'qtchan' has been removed due to lack of maintenance upstream"; # Added 2025-07-01
   qtile-unwrapped = throw "'qtile-unwrapped' has been renamed to/replaced by 'python3.pkgs.qtile'"; # Converted to throw 2025-10-27
+  QuadProgpp = warnAlias "'QuadProgpp' has been renamed to 'quadprogpp'" quadprogpp; # Added 2026-02-12
   quantum-espresso-mpi = throw "'quantum-espresso-mpi' has been renamed to/replaced by 'quantum-espresso'"; # Converted to throw 2025-10-27
   quaternion-qt5 = throw "'quaternion-qt5' has been removed as quaternion dropped Qt5 support with v0.0.97.1"; # Added 2025-05-24
   quaternion-qt6 = warnAlias "'quaternion-qt6 has been renamed to quaternion" quaternion; # Added 2025-12-31
