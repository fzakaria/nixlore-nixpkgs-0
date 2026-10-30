From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.iammeter: enable tests
Date: Fri, 30 Oct 2026 09:24:30 +0000
Message-ID: <580895.patch.1ef032013d8f@nixpkgs.nixlore.dev>
In-Reply-To: <580895@nixpkgs.nixlore.dev>
References: <580895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580895/commits/1ef032013d8fde422c073f499cc3479e2090dc14
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/iammeter/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/python-modules/iammeter/default.nix b/pkgs/development/python-modules/iammeter/default.nix
index d7ac4e66dfa2..408d766e2b64 100644
--- a/pkgs/development/python-modules/iammeter/default.nix
+++ b/pkgs/development/python-modules/iammeter/default.nix
@@ -3,6 +3,8 @@
   aiohttp,
   buildPythonPackage,
   fetchFromGitHub,
+  pytest-asyncio,
+  pytestCheckHook,
   requests,
   setuptools,
   voluptuous,
@@ -30,6 +32,11 @@ buildPythonPackage (finalAttrs: {
     voluptuous
   ];
 
+  nativeCheckInputs = [
+    pytest-asyncio
+    pytestCheckHook
+  ];
+
   pythonImportsCheck = [ "iammeter" ];
 
   meta = {
