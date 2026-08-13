From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 94/98] python3Packages.oslo-log: 8.1.0 -> 8.3.0
Date: Thu, 13 Aug 2026 05:42:19 +0000
Message-ID: <552126.patch.2b6f6465f291@nixpkgs.nixlore.dev>
In-Reply-To: <552126@nixpkgs.nixlore.dev>
References: <552126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552126/commits/2b6f6465f291e7370a14e539f2e469bf172b659f
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/openstack/oslo.log/compare/8.1.0...8.3.0
(cherry picked from commit 71bf9686498744de6f0592596d86fc84b0227768)
Otherwise it fails, probably after patch-level python3 updates:
https://hydra.nixos.org/build/342302590/step/2/log/tail
---
 .../python-modules/oslo-log/default.nix        | 18 ++++++++----------
 1 file changed, 8 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/oslo-log/default.nix b/pkgs/development/python-modules/oslo-log/default.nix
index c221fb175b4c..50bb52bcb7cb 100644
--- a/pkgs/development/python-modules/oslo-log/default.nix
+++ b/pkgs/development/python-modules/oslo-log/default.nix
@@ -1,6 +1,5 @@
 {
   lib,
-  stdenv,
   buildPythonPackage,
   fetchFromGitHub,
 
@@ -11,11 +10,11 @@
   debtcollector,
   oslo-config,
   oslo-context,
+  oslo-i18n,
   oslo-serialization,
   oslo-utils,
   pbr,
   python-dateutil,
-  pyinotify,
 
   # tests
   eventlet,
@@ -25,14 +24,14 @@
 
 buildPythonPackage rec {
   pname = "oslo-log";
-  version = "8.1.0";
+  version = "8.3.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "openstack";
     repo = "oslo.log";
     tag = version;
-    hash = "sha256-ThRJ2rfVStnVOwcu8ZaKDjqb4jT6YE+n+iOFtmR8rwQ=";
+    hash = "sha256-teESuCQg8fxCWPMUWTTYyBIGSn9m916Uoy3UkWArVVs=";
   };
 
   # Manually set version because prb wants to get it from the git upstream repository (and we are
@@ -45,12 +44,12 @@ buildPythonPackage rec {
     debtcollector
     oslo-config
     oslo-context
+    oslo-i18n
     oslo-serialization
     oslo-utils
     pbr
     python-dateutil
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isLinux [ pyinotify ];
+  ];
 
   nativeCheckInputs = [
     eventlet
@@ -59,11 +58,10 @@ buildPythonPackage rec {
   ];
 
   disabledTests = [
-    # not compatible with sandbox
-    "test_logging_handle_error"
     # Incompatible Exception Representation, displaying natively
-    "test_rate_limit"
-    "test_rate_limit_except_level"
+    "test_logging_handle_error"
+    "test_rotate_log"
+    "test_timed_rotate_log"
   ];
 
   pythonImportsCheck = [ "oslo_log" ];
