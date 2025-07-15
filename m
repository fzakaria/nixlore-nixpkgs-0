From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] python3Packages.async-upnp-client: 0.44.0 -> 0.45.0
Date: Tue, 15 Jul 2025 02:19:01 +0000
Message-ID: <425268.patch.053adb73ef1c@nixpkgs.nixlore.dev>
In-Reply-To: <425268@nixpkgs.nixlore.dev>
References: <425268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425268/commits/053adb73ef1c6ae7e457c0de851eda3662b873ee
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/StevenLooman/async_upnp_client/compare/refs/tags/0.44.0...refs/tags/0.45.0

Changelog: https://github.com/StevenLooman/async_upnp_client/blob/0.45.0/CHANGES.rst
---
 .../async-upnp-client/default.nix               | 17 ++++++++---------
 1 file changed, 8 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/async-upnp-client/default.nix b/pkgs/development/python-modules/async-upnp-client/default.nix
index e32ff8c39b00..eeb46da90ca7 100644
--- a/pkgs/development/python-modules/async-upnp-client/default.nix
+++ b/pkgs/development/python-modules/async-upnp-client/default.nix
@@ -3,7 +3,6 @@
   stdenv,
   buildPythonPackage,
   fetchFromGitHub,
-  pythonOlder,
 
   # build-system
   setuptools,
@@ -23,16 +22,14 @@
 
 buildPythonPackage rec {
   pname = "async-upnp-client";
-  version = "0.44.0";
+  version = "0.45.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.8";
-
   src = fetchFromGitHub {
     owner = "StevenLooman";
     repo = "async_upnp_client";
     tag = version;
-    hash = "sha256-xtouCq8nkvXxgZ0jX4VuTU41xxrAkXqWEpZg/vms4Zo=";
+    hash = "sha256-bRUEnedPDFBgpJeDPRG6e6fQUJ/R2RaasVKHZX7COp8=";
   };
 
   pythonRelaxDeps = [
@@ -57,6 +54,8 @@ buildPythonPackage rec {
   ];
 
   disabledTests = [
+    "test_decode_ssdp_packet"
+    "test_microsoft_butchers_ssdp"
     # socket.gaierror: [Errno -2] Name or service not known
     "test_async_get_local_ip"
     "test_get_local_ip"
@@ -69,12 +68,12 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "async_upnp_client" ];
 
-  meta = with lib; {
+  meta = {
     description = "Asyncio UPnP Client library for Python";
     homepage = "https://github.com/StevenLooman/async_upnp_client";
-    changelog = "https://github.com/StevenLooman/async_upnp_client/blob/${version}/CHANGES.rst";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ hexa ];
+    changelog = "https://github.com/StevenLooman/async_upnp_client/blob/${src.tag}/CHANGES.rst";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ hexa ];
     mainProgram = "upnp-client";
   };
 }
