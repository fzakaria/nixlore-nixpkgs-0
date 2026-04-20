From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.async-upnp-client: 0.46.2 -> 0.47.0
Date: Mon, 20 Apr 2026 23:43:36 +0000
Message-ID: <511914.patch.c5a067510907@nixpkgs.nixlore.dev>
In-Reply-To: <511914@nixpkgs.nixlore.dev>
References: <511914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511914/commits/c5a067510907642055a47d97359f2395ae95c9bf
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/StevenLooman/async_upnp_client/blob/0.47.0/CHANGES.rst
---
 .../python-modules/async-upnp-client/default.nix     | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/async-upnp-client/default.nix b/pkgs/development/python-modules/async-upnp-client/default.nix
index 2c46c24ab636..fde4d03df6c8 100644
--- a/pkgs/development/python-modules/async-upnp-client/default.nix
+++ b/pkgs/development/python-modules/async-upnp-client/default.nix
@@ -19,16 +19,16 @@
   pytestCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "async-upnp-client";
-  version = "0.46.2";
+  version = "0.47.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "StevenLooman";
     repo = "async_upnp_client";
-    tag = version;
-    hash = "sha256-KJiEfu+JKDycBT14gFK4sBFCG3TN61DZEDth9y6CHp4=";
+    tag = finalAttrs.version;
+    hash = "sha256-64PF+3DEBOI1fu/jA43hrY4uxm0fas/2B2/o28Rhfao=";
   };
 
   build-system = [ setuptools ];
@@ -63,9 +63,9 @@ buildPythonPackage rec {
   meta = {
     description = "Asyncio UPnP Client library for Python";
     homepage = "https://github.com/StevenLooman/async_upnp_client";
-    changelog = "https://github.com/StevenLooman/async_upnp_client/blob/${src.tag}/CHANGES.rst";
+    changelog = "https://github.com/StevenLooman/async_upnp_client/blob/${finalAttrs.src.tag}/CHANGES.rst";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ hexa ];
     mainProgram = "upnp-client";
   };
-}
+})
