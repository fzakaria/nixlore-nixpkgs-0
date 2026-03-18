From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.cflib: fix tests
Date: Wed, 18 Mar 2026 01:01:53 +0000
Message-ID: <500881.patch.156697111a5a@nixpkgs.nixlore.dev>
In-Reply-To: <500881@nixpkgs.nixlore.dev>
References: <500881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500881/commits/156697111a5ac25fad44f4cc77ccc2005f478f2b
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cflib/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/cflib/default.nix b/pkgs/development/python-modules/cflib/default.nix
index ec7fa149f29b..898dca90e8c4 100644
--- a/pkgs/development/python-modules/cflib/default.nix
+++ b/pkgs/development/python-modules/cflib/default.nix
@@ -7,7 +7,6 @@
   libusb-package,
   numpy,
   packaging,
-  pyserial,
   pyusb,
   scipy,
   pytestCheckHook,
@@ -43,13 +42,13 @@ buildPythonPackage rec {
     libusb-package
     numpy
     packaging
-    pyserial
     pyusb
     scipy
   ];
 
   disabledTestPaths = [
     # exception: Cannot find a Crazyradio Dongle (HW required)
+    "examples/radio/radio_test.py"
     "sys_test/single_cf_grounded/"
     "sys_test/swarm_test_rig/"
   ];
