From: "Polyfloyd" <floyd@polyfloyd.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pylxd: 2.4.0 -> 2.4.3 (#594114, #596619)
Date: Fri, 04 Dec 2026 13:47:26 +0000
Message-ID: <597509.patch.17e997f24103@nixpkgs.nixlore.dev>
In-Reply-To: <597509@nixpkgs.nixlore.dev>
References: <597509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597509/commits/17e997f241036d2b85efd62d4c3b6a108f306e1a
X-GitHub-Login: polyfloyd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../python-modules/pylxd/default.nix            | 17 +++++------------
 1 file changed, 5 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/pylxd/default.nix b/pkgs/development/python-modules/pylxd/default.nix
index e9044fb1b872..e2f65f8721dc 100644
--- a/pkgs/development/python-modules/pylxd/default.nix
+++ b/pkgs/development/python-modules/pylxd/default.nix
@@ -4,31 +4,28 @@
   cryptography,
   ddt,
   fetchFromGitHub,
-  mock-services,
   pytestCheckHook,
   python-dateutil,
   requests,
   urllib3,
+  requests-mock,
   requests-toolbelt,
-  requests-unixsocket,
   setuptools,
   ws4py,
 }:
 
 buildPythonPackage rec {
   pname = "pylxd";
-  version = "2.4.0";
+  version = "2.4.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "canonical";
     repo = "pylxd";
     tag = version;
-    hash = "sha256-s3BdHZFNkXRT1MoLQCQ4+XPPFanZNZVgOSmYhJkx7JE=";
+    hash = "sha256-q5/hYmfmXTWDNMIHF26ri/qtzMC0xRIz3CoHfGqQVXc=";
   };
 
-  pythonRelaxDeps = [ "urllib3" ];
-
   build-system = [ setuptools ];
 
   dependencies = [
@@ -36,21 +33,17 @@ buildPythonPackage rec {
     python-dateutil
     requests
     requests-toolbelt
-    requests-unixsocket
     urllib3
     ws4py
   ];
 
   nativeCheckInputs = [
     ddt
-    mock-services
     pytestCheckHook
+    requests-mock
   ];
 
-  disabledTestPaths = [
-    "integration"
-    "migration"
-  ];
+  disabledTestPaths = [ "integration" ];
 
   pythonImportsCheck = [ "pylxd" ];
 
