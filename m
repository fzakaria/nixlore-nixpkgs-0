From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/14] libsForQt5.kweathercore: drop
Date: Fri, 22 Aug 2025 08:03:24 +0000
Message-ID: <435812.patch.45c8546d76b2@nixpkgs.nixlore.dev>
In-Reply-To: <435812@nixpkgs.nixlore.dev>
References: <435812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435812/commits/45c8546d76b2cd07e35e879a00608b4c12112031
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/kweathercore/default.nix        | 38 -------------------
 pkgs/top-level/qt5-packages.nix               |  2 -
 2 files changed, 40 deletions(-)
 delete mode 100644 pkgs/development/libraries/kweathercore/default.nix

diff --git a/pkgs/development/libraries/kweathercore/default.nix b/pkgs/development/libraries/kweathercore/default.nix
deleted file mode 100644
index 69fd778b59a5..000000000000
--- a/pkgs/development/libraries/kweathercore/default.nix
+++ /dev/null
@@ -1,38 +0,0 @@
-{
-  mkDerivation,
-  lib,
-  fetchFromGitLab,
-  extra-cmake-modules,
-  kholidays,
-  ki18n,
-  qtlocation,
-}:
-
-mkDerivation rec {
-  pname = "kweathercore";
-  version = "0.7";
-
-  src = fetchFromGitLab {
-    domain = "invent.kde.org";
-    owner = "libraries";
-    repo = pname;
-    rev = "v${version}";
-    sha256 = "sha256-CnnoPkgz97SfDG13zfyIWweVnp2oxAChTPKFxJC+L8A=";
-  };
-
-  buildInputs = [
-    kholidays
-    ki18n
-    qtlocation
-  ];
-
-  nativeBuildInputs = [ extra-cmake-modules ];
-
-  meta = with lib; {
-    license = [ licenses.cc0 ];
-    maintainers = [ ];
-    description = ''
-      Library to facilitate retrieval of weather information including forecasts and alerts
-    '';
-  };
-}
diff --git a/pkgs/top-level/qt5-packages.nix b/pkgs/top-level/qt5-packages.nix
index e1eb16e5f244..8ec3af5a0414 100644
--- a/pkgs/top-level/qt5-packages.nix
+++ b/pkgs/top-level/qt5-packages.nix
@@ -103,8 +103,6 @@ makeScopeWithSplicing' {
 
         kuserfeedback = callPackage ../development/libraries/kuserfeedback { };
 
-        kweathercore = libsForQt5.callPackage ../development/libraries/kweathercore { };
-
         ldutils = callPackage ../development/libraries/ldutils { };
 
         libcommuni = callPackage ../development/libraries/libcommuni { };
