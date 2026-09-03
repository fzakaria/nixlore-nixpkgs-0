From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] manilaclient: 6.0.0 -> 6.3.0
Date: Thu, 03 Sep 2026 03:22:13 +0000
Message-ID: <559362.patch.6e4db0bf821c@nixpkgs.nixlore.dev>
In-Reply-To: <559362@nixpkgs.nixlore.dev>
References: <559362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559362/commits/6e4db0bf821c46e2f9cca0e3166ddf502aa9e306
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/python-manilaclient/default.nix        | 4 ++--
 .../python-modules/python-manilaclient/tests.nix          | 8 ++------
 2 files changed, 4 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/python-manilaclient/default.nix b/pkgs/development/python-modules/python-manilaclient/default.nix
index 106d4755dd99..07cb464ae267 100644
--- a/pkgs/development/python-modules/python-manilaclient/default.nix
+++ b/pkgs/development/python-modules/python-manilaclient/default.nix
@@ -21,13 +21,13 @@
 
 buildPythonPackage rec {
   pname = "python-manilaclient";
-  version = "6.0.0";
+  version = "6.3.0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "python_manilaclient";
     inherit version;
-    hash = "sha256-EQwsbwZzFXE+KKDH2SxlC6G8oFvdXo2bK4bJKJZfrVw=";
+    hash = "sha256-ktc2Z6GsIKsINYjokStZdpvgcG8g+26YRewG09cnI9Q=";
   };
 
   build-system = [
diff --git a/pkgs/development/python-modules/python-manilaclient/tests.nix b/pkgs/development/python-modules/python-manilaclient/tests.nix
index 47c17f976b8c..1292fc544e68 100644
--- a/pkgs/development/python-modules/python-manilaclient/tests.nix
+++ b/pkgs/development/python-modules/python-manilaclient/tests.nix
@@ -5,7 +5,7 @@
   python-manilaclient,
   python-openstackclient,
   requests-mock,
-  stestr,
+  stestrCheckHook,
   tempest,
   testtools,
 }:
@@ -24,12 +24,8 @@ buildPythonPackage {
     python-manilaclient
     python-openstackclient
     requests-mock
-    stestr
+    stestrCheckHook
     tempest
     testtools
   ];
-
-  checkPhase = ''
-    stestr run
-  '';
 }
