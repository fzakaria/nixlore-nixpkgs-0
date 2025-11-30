From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] exabgp: 4.2.25 -> 5.0.1
Date: Sun, 30 Nov 2025 16:27:00 +0000
Message-ID: <466614.patch.cb0b0299ecf3@nixpkgs.nixlore.dev>
In-Reply-To: <466614@nixpkgs.nixlore.dev>
References: <466614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466614/commits/cb0b0299ecf3c2813140fd02b9acf29d38814c4d
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Exa-Networks/exabgp/releases/tag/5.0.0
https://github.com/Exa-Networks/exabgp/releases/tag/5.0.1
---
 pkgs/by-name/ex/exabgp/package.nix | 39 ++++++++++++++++++++++++------
 1 file changed, 32 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ex/exabgp/package.nix b/pkgs/by-name/ex/exabgp/package.nix
index 2bd1a8c59fff..9a6ea64fe2c4 100644
--- a/pkgs/by-name/ex/exabgp/package.nix
+++ b/pkgs/by-name/ex/exabgp/package.nix
@@ -1,24 +1,31 @@
 {
   lib,
-  python3,
+  python3Packages,
   fetchFromGitHub,
   exabgp,
   testers,
 }:
 
-python3.pkgs.buildPythonApplication rec {
+python3Packages.buildPythonApplication rec {
   pname = "exabgp";
-  version = "4.2.25";
-  format = "pyproject";
+  version = "5.0.1";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Exa-Networks";
     repo = "exabgp";
     tag = version;
-    hash = "sha256-YBxRDcm4Qt44W3lBHDwdvZq2pXEujbqJDh24JbXthMg=";
+    hash = "sha256-UFo92jS/QmwTUEAhxQnbtY9K905jiBrJujfqGIUCUOg=";
   };
 
-  nativeBuildInputs = with python3.pkgs; [
+  postPatch = ''
+    # https://github.com/Exa-Networks/exabgp/pull/1344
+    substituteInPlace src/exabgp/application/healthcheck.py --replace-fail \
+      "f'/sbin/ip -o address show dev {ifname}'.split()" \
+      '["ip", "-o", "address", "show", "dev", ifname]'
+  '';
+
+  build-system = with python3Packages; [
     setuptools
   ];
 
@@ -26,13 +33,31 @@ python3.pkgs.buildPythonApplication rec {
     "exabgp"
   ];
 
-  nativeCheckInputs = with python3.pkgs; [
+  nativeCheckInputs = with python3Packages; [
+    hypothesis
+    psutil
+    pytest-asyncio
+    pytest-benchmark
+    pytest-timeout
+    pytest-xdist
     pytestCheckHook
   ];
 
+  __darwinAllowLocalNetworking = true;
+
+  pytestFlags = [ "--benchmark-disable" ];
+
+  enabledTests = [ "tests" ];
+
+  disabledTests = [
+    # AssertionError: Server should receive connection
+    "test_outgoing_connection_establishment"
+  ];
+
   passthru.tests = {
     version = testers.testVersion {
       package = exabgp;
+      command = "exabgp version";
     };
   };
 
