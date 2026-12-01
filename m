From: "Otavio Salvador" <otavio@ossystems.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.smpclient: 7.0.1 -> 7.4.0
Date: Tue, 01 Dec 2026 17:20:00 +0000
Message-ID: <596191.patch.6ef0c38f0602@nixpkgs.nixlore.dev>
In-Reply-To: <596191@nixpkgs.nixlore.dev>
References: <596191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596191/commits/6ef0c38f0602d31286953319dce27e478e76ee02
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Version 7.1.0 adds the bumble optional dependency group (bumble, libusb1
and platformdirs). Add this group to the package. Upstream pins bumble
to 0.0.228, but nixpkgs has 0.0.236. The bumble transport tests pass
with this version, thus relax the pin.

The hci_firmware optional dependency group is not available. It
requires zephyr-4.4.0-hci, which is a set of prebuilt Zephyr HCI
firmware packages that are not in nixpkgs. The module that uses it
gives an ImportError only when it is not available.

Changelog: https://github.com/intercreate/smpclient/compare/7.0.1...7.4.0
Assisted-by: Claude Code (claude-opus-5-5)
---
 .../python-modules/smpclient/default.nix           | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/smpclient/default.nix b/pkgs/development/python-modules/smpclient/default.nix
index ab15d1a01dcd..5fdf060e3e37 100644
--- a/pkgs/development/python-modules/smpclient/default.nix
+++ b/pkgs/development/python-modules/smpclient/default.nix
@@ -2,11 +2,14 @@
   lib,
   async-timeout,
   bleak,
+  bumble,
   buildPythonPackage,
   fetchFromGitHub,
   hatch-vcs,
   hatchling,
   intelhex,
+  libusb1,
+  platformdirs,
   pyserial,
   pytest-asyncio,
   pytestCheckHook,
@@ -15,14 +18,14 @@
 
 buildPythonPackage rec {
   pname = "smpclient";
-  version = "7.0.1";
+  version = "7.4.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "intercreate";
     repo = "smpclient";
     tag = version;
-    hash = "sha256-5o2z+cyOVpTNpOdc9GfFNmqcOhbGgbFM0qGng44E1xE=";
+    hash = "sha256-+bAT7EfSQPJIghk09Xhb2+STz0T9FkmrOfvJugY1OH4=";
   };
 
   env.HATCH_BUILD_HOOK_VCS_VERSION = version;
@@ -33,6 +36,8 @@ buildPythonPackage rec {
     hatch-vcs
   ];
 
+  pythonRelaxDeps = [ "bumble" ];
+
   dependencies = [
     async-timeout
     intelhex
@@ -43,6 +48,11 @@ buildPythonPackage rec {
     serial = [ pyserial ];
     ble = [ bleak ];
     udp = [ ];
+    bumble = [
+      bumble
+      libusb1
+      platformdirs
+    ];
     all = lib.concatAttrValues (lib.removeAttrs optional-dependencies [ "all" ]);
   };
 
