From: "aiotter" <git@aiotter.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] python3Packages.pytak: 7.3.10 -> 7.6.1
Date: Tue, 17 Nov 2026 05:43:13 +0000
Message-ID: <589337.patch.2497038c51a5@nixpkgs.nixlore.dev>
In-Reply-To: <589337@nixpkgs.nixlore.dev>
References: <589337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589337/commits/2497038c51a54ea42534a82da5398d1a42b96957
X-GitHub-Login: aiotter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pytak/default.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pytak/default.nix b/pkgs/development/python-modules/pytak/default.nix
index c7d05d136773..4a7aabba1212 100644
--- a/pkgs/development/python-modules/pytak/default.nix
+++ b/pkgs/development/python-modules/pytak/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
   fetchFromGitHub,
   setuptools,
@@ -7,18 +8,19 @@
   aiohttp,
   pytestCheckHook,
   pytest-asyncio,
+  writableTmpDirAsHomeHook,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "pytak";
-  version = "7.3.10";
+  version = "7.6.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "snstac";
     repo = "pytak";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-LHiIRNVasgeKXqPPyYZ9TUbZYqatPxbkp904NRzXOlA=";
+    hash = "sha256-BzX5B8Gavpini1oLtQ+Dal31BpW8SGlwg7OO9r1Of+A=";
   };
 
   build-system = [ setuptools ];
@@ -31,6 +33,7 @@ buildPythonPackage (finalAttrs: {
   nativeCheckInputs = [
     pytestCheckHook
     pytest-asyncio
+    writableTmpDirAsHomeHook
   ];
 
   disabledTests = [
@@ -38,6 +41,10 @@ buildPythonPackage (finalAttrs: {
     "test_protocol_factory_udp_multicast"
     "test_protocol_factory_udp_multicast_wo"
     "test_protocol_factory_udp_multicast_ro"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    "test_reuseaddr_is_set_before_bind"
+    "test_second_subscriber_can_bind"
   ];
 
   # Tests need to resolve localhost and bind local sockets
