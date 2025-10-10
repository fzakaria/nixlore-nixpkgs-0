From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.xknx: modernize
Date: Fri, 10 Oct 2025 18:48:26 +0000
Message-ID: <450755.patch.8b704fa159b5@nixpkgs.nixlore.dev>
In-Reply-To: <450755@nixpkgs.nixlore.dev>
References: <450755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450755/commits/8b704fa159b55b615de3f7f65cb421c102ab0fef
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/xknx/default.nix           | 22 ++++---------------
 1 file changed, 4 insertions(+), 18 deletions(-)

diff --git a/pkgs/development/python-modules/xknx/default.nix b/pkgs/development/python-modules/xknx/default.nix
index b0dbdbff4b8c..67a6df8c1844 100644
--- a/pkgs/development/python-modules/xknx/default.nix
+++ b/pkgs/development/python-modules/xknx/default.nix
@@ -1,14 +1,12 @@
 {
   lib,
-  async-timeout,
   buildPythonPackage,
   fetchFromGitHub,
   cryptography,
   ifaddr,
   freezegun,
-  pytest-asyncio_0,
+  pytest-asyncio,
   pytestCheckHook,
-  pythonOlder,
   setuptools,
 }:
 
@@ -17,8 +15,6 @@ buildPythonPackage rec {
   version = "3.9.1";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchFromGitHub {
     owner = "XKNX";
     repo = "xknx";
@@ -31,12 +27,11 @@ buildPythonPackage rec {
   dependencies = [
     cryptography
     ifaddr
-  ]
-  ++ lib.optionals (pythonOlder "3.11") [ async-timeout ];
+  ];
 
   nativeCheckInputs = [
     freezegun
-    pytest-asyncio_0
+    pytest-asyncio
     pytestCheckHook
   ];
 
@@ -49,15 +44,6 @@ buildPythonPackage rec {
     "test_start_secure_routing_explicit_keyring"
     "test_start_secure_routing_knx_keys"
     "test_start_secure_routing_manual"
-    # RuntimeError: Event loop is closed
-    "test_has_group_address_localtime"
-    "test_invalid_authentication"
-    "test_invalid_frames"
-    "test_no_authentication"
-    "test_process_read_localtime"
-    "test_sync_date"
-    "test_sync_datetime"
-    "test_sync_time_local"
   ];
 
   meta = with lib; {
@@ -67,7 +53,7 @@ buildPythonPackage rec {
       packets. It provides support for KNX/IP routing and tunneling devices.
     '';
     homepage = "https://github.com/XKNX/xknx";
-    changelog = "https://github.com/XKNX/xknx/releases/tag/${version}";
+    changelog = "https://github.com/XKNX/xknx/releases/tag/${src.tag}";
     license = licenses.mit;
     maintainers = with maintainers; [ fab ];
     platforms = platforms.linux;
