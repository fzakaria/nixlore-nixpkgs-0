From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/10] python3Packages.aioindiallsky: 0.1.7 -> 0.1.8
Date: Tue, 17 Nov 2026 16:40:20 +0000
Message-ID: <589577.patch.5d3758bb406b@nixpkgs.nixlore.dev>
In-Reply-To: <589577@nixpkgs.nixlore.dev>
References: <589577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589577/commits/5d3758bb406b47e664a909d8da76e3cd614bcfe5
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/TN-1/aioindiallsky/releases/tag/V0.1.8
---
 .../python-modules/aioindiallsky/default.nix           | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aioindiallsky/default.nix b/pkgs/development/python-modules/aioindiallsky/default.nix
index 9daef0bd5642..51002a6327ea 100644
--- a/pkgs/development/python-modules/aioindiallsky/default.nix
+++ b/pkgs/development/python-modules/aioindiallsky/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "aioindiallsky";
-  version = "0.1.7";
+  version = "0.1.8";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "TN-1";
     repo = "aioindiallsky";
     tag = "V${finalAttrs.version}";
-    hash = "sha256-bmib7Rimx9R/59DKed+H0l/9aeEQnP3vnuNJlqJjsZc=";
+    hash = "sha256-DTw1ItFlmSwHjnlvHdW8QGkYX4BkMgJANFb67ht8qow=";
   };
 
   build-system = [ setuptools ];
@@ -31,6 +31,12 @@ buildPythonPackage (finalAttrs: {
     pytestCheckHook
   ];
 
+  disabledTests = [
+    # network access
+    "test_login_success"
+    "test_login_failure"
+  ];
+
   pythonImportsCheck = [ "aioindiallsky" ];
 
   meta = {
