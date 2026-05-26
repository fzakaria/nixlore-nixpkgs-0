From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/12] python3Packages.bleak-retry-connector: 4.6.0 -> 4.6.1
Date: Tue, 26 May 2026 10:11:18 +0000
Message-ID: <524400.patch.5d4ccda94289@nixpkgs.nixlore.dev>
In-Reply-To: <524400@nixpkgs.nixlore.dev>
References: <524400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524400/commits/5d4ccda942894616f33feaf893064c70a3f2457d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Bluetooth-Devices/bleak-retry-connector/compare/v4.6.0...v4.6.1

Changelog: https://github.com/Bluetooth-Devices/bleak-retry-connector/releases/tag/v4.6.1
---
 .../python-modules/bleak-retry-connector/default.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/bleak-retry-connector/default.nix b/pkgs/development/python-modules/bleak-retry-connector/default.nix
index d9922f1a4d0e..84aea6b2c402 100644
--- a/pkgs/development/python-modules/bleak-retry-connector/default.nix
+++ b/pkgs/development/python-modules/bleak-retry-connector/default.nix
@@ -1,27 +1,28 @@
 {
   lib,
+  stdenv,
   bleak,
+  blockbuster,
   bluetooth-adapters,
-  dbus-fast,
   buildPythonPackage,
+  dbus-fast,
   fetchFromGitHub,
   poetry-core,
-  pytestCheckHook,
   pytest-asyncio,
   pytest-cov-stub,
-  stdenv,
+  pytestCheckHook,
 }:
 
 buildPythonPackage rec {
   pname = "bleak-retry-connector";
-  version = "4.6.0";
+  version = "4.6.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Bluetooth-Devices";
     repo = "bleak-retry-connector";
     tag = "v${version}";
-    hash = "sha256-wUfIP0UHL60AAq38j4Kc2enTccdhT7aaSrXWJ1y5+7I=";
+    hash = "sha256-SGQ+9HjD6VhxZwmjh1K/EHbUIFE/bbtLBwmauU/IEJM=";
   };
 
   build-system = [ poetry-core ];
@@ -35,6 +36,7 @@ buildPythonPackage rec {
   ];
 
   nativeCheckInputs = [
+    blockbuster
     pytest-asyncio
     pytest-cov-stub
     pytestCheckHook
