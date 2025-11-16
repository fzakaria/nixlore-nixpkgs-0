From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.dbus-fast: 2.44.5 -> 2.46.3
Date: Sun, 16 Nov 2025 17:14:42 +0000
Message-ID: <462301.patch.6813c6a9d1aa@nixpkgs.nixlore.dev>
In-Reply-To: <462301@nixpkgs.nixlore.dev>
References: <462301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462301/commits/6813c6a9d1aa68c63e609168bf333a28afdb4036
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Bluetooth-Devices/dbus-fast/compare/v2.44.5...v2.46.3

Changelog: https://github.com/Bluetooth-Devices/dbus-fast/releases/tag/v2.44.6
           https://github.com/Bluetooth-Devices/dbus-fast/releases/tag/v2.45.0
           https://github.com/Bluetooth-Devices/dbus-fast/releases/tag/v2.45.1
           https://github.com/Bluetooth-Devices/dbus-fast/releases/tag/v2.45.2
           https://github.com/Bluetooth-Devices/dbus-fast/releases/tag/v2.45.3
           https://github.com/Bluetooth-Devices/dbus-fast/releases/tag/v2.46.0
           https://github.com/Bluetooth-Devices/dbus-fast/releases/tag/v2.46.1
           https://github.com/Bluetooth-Devices/dbus-fast/releases/tag/v2.46.2
           https://github.com/Bluetooth-Devices/dbus-fast/releases/tag/v2.46.3
---
 pkgs/development/python-modules/dbus-fast/default.nix | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/dbus-fast/default.nix b/pkgs/development/python-modules/dbus-fast/default.nix
index 18d2e8943683..c76ae6dd2b32 100644
--- a/pkgs/development/python-modules/dbus-fast/default.nix
+++ b/pkgs/development/python-modules/dbus-fast/default.nix
@@ -11,27 +11,24 @@
   pytest-codspeed,
   pytest-cov-stub,
   python,
-  pythonOlder,
   setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "dbus-fast";
-  version = "2.44.5";
+  version = "2.46.3";
   pyproject = true;
 
-  disabled = pythonOlder "3.9";
-
   src = fetchFromGitHub {
     owner = "Bluetooth-Devices";
     repo = "dbus-fast";
     tag = "v${version}";
-    hash = "sha256-dDUZjV6bwSlWclKmJAROB4OQsCzTUswmYe2LmFiIiz0=";
+    hash = "sha256-Z/TuYRpmMTU86pJAFDY2J9RG4YfsDcOJsl+71yEVgSI=";
   };
 
   postPatch = ''
     substituteInPlace pyproject.toml \
-      --replace-fail "Cython>=3,<3.1.0" Cython
+      --replace-fail "Cython>=3,<3.3.0" Cython
   '';
 
   # The project can build both an optimized cython version and an unoptimized
