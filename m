From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/17] python314Packages.sendspin: 5.9.0 -> 7.4.0
Date: Mon, 29 Jun 2026 15:38:35 +0000
Message-ID: <536704.patch.5744bb6c6a80@nixpkgs.nixlore.dev>
In-Reply-To: <536704@nixpkgs.nixlore.dev>
References: <536704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536704/commits/5744bb6c6a80472b89356cb7658962340c1bc3d0
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Sendspin/sendspin-cli/compare/5.9.0...7.4.0

Changelog: https://github.com/Sendspin/sendspin-cli/releases/tag/6.0.0
Changelog: https://github.com/Sendspin/sendspin-cli/releases/tag/7.0.0
Changelog: https://github.com/Sendspin/sendspin-cli/releases/tag/7.1.0
Changelog: https://github.com/Sendspin/sendspin-cli/releases/tag/7.2.0
Changelog: https://github.com/Sendspin/sendspin-cli/releases/tag/7.3.0
Changelog: https://github.com/Sendspin/sendspin-cli/releases/tag/7.3.1
Changelog: https://github.com/Sendspin/sendspin-cli/releases/tag/7.4.0
---
 .../python-modules/sendspin/default.nix        | 18 +++++++++++-------
 1 file changed, 11 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/sendspin/default.nix b/pkgs/development/python-modules/sendspin/default.nix
index 67e7bf4a0e44..64c212f41054 100644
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
+  version = "7.4.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Sendspin";
     repo = "sendspin-cli";
     tag = finalAttrs.version;
-    hash = "sha256-g+qw3mDHij50CEDKGjltMGNZoI6/HeJQ8zq8NSvD3Ls=";
+    hash = "sha256-B375jsOik0IdLtozH3t3hZKqoO+dtqkzX2bk5YuoO9Y=";
   };
 
   postPatch = ''
@@ -45,20 +46,23 @@ buildPythonPackage (finalAttrs: {
     readchar
     rich
     sounddevice
-  ];
+  ]
+  ++ aiosendspin.optional-dependencies.server;
 
   optional-dependencies = {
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
+    # requires internet
+    "test_multi_worker_starts_and_serves_status"
   ];
 
   meta = {
