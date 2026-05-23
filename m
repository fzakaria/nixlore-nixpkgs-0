From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.sendspin: 5.9.0 -> 7.3.1
Date: Sat, 23 May 2026 18:25:25 +0000
Message-ID: <523435.patch.8df9e864f701@nixpkgs.nixlore.dev>
In-Reply-To: <523435@nixpkgs.nixlore.dev>
References: <523435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523435/commits/8df9e864f7018868b1380a9afdd2042193a95309
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Sendspin/sendspin-cli/compare/5.9.0...7.3.1

Changelog: https://github.com/Sendspin/sendspin-cli/releases/tag/7.3.1
---
 .../python-modules/sendspin/default.nix           | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/sendspin/default.nix b/pkgs/development/python-modules/sendspin/default.nix
index 67e7bf4a0e44..444a4b4cf308 100644
--- a/pkgs/development/python-modules/sendspin/default.nix
+++ b/pkgs/development/python-modules/sendspin/default.nix
@@ -8,6 +8,7 @@
   numpy,
   pulsectl-asyncio,
   pychromecast,
+  pytest-asyncio,
   pytestCheckHook,
   qrcode,
   readchar,
@@ -18,14 +19,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "sendspin";
-  version = "5.9.0";
+  version = "7.3.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Sendspin";
     repo = "sendspin-cli";
     tag = finalAttrs.version;
-    hash = "sha256-g+qw3mDHij50CEDKGjltMGNZoI6/HeJQ8zq8NSvD3Ls=";
+    hash = "sha256-LeRlNgPPK6T0HqaoSO7r6x7a+zWmNzFJqt+5fNHPhTo=";
   };
 
   postPatch = ''
@@ -51,14 +52,16 @@ buildPythonPackage (finalAttrs: {
     cast = [ pychromecast ];
   };
 
-  nativeCheckInputs = [ pytestCheckHook ];
+  nativeCheckInputs = [
+    pytest-asyncio
+    pytestCheckHook
+  ];
 
   pythonImportsCheck = [ "sendspin" ];
 
   disabledTests = [
-    #  AssertionError: assert None == (1, 'Digital')
-    "test_alsa_available_for_hw_device_with_mixer"
-    "test_hifiberry_dac_discovery"
+    # ConnectionRefusedError: [Errno 111] Connect call failed ('127.0.0.1', 19800)
+    "test_multi_worker_starts_and_serves_status"
   ];
 
   meta = {
