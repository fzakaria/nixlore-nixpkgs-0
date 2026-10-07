From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 010/100] python3Packages.besen: 0.3.4 -> 0.4.7
Date: Wed, 07 Oct 2026 16:29:16 +0000
Message-ID: <571402.patch.2b264fdcec6e@nixpkgs.nixlore.dev>
In-Reply-To: <571402@nixpkgs.nixlore.dev>
References: <571402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571402/commits/2b264fdcec6e7ccfa337b8df56b891787d492df1
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/moryoav/besen/releases/tag/library-v0.4.7
---
 .../python-modules/besen/default.nix           | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/besen/default.nix b/pkgs/development/python-modules/besen/default.nix
index 6545379143f0..445cdbc6dc39 100644
--- a/pkgs/development/python-modules/besen/default.nix
+++ b/pkgs/development/python-modules/besen/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "besen";
-  version = "0.3.4";
+  version = "0.4.7";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "moryoav";
     repo = "besen";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-abWF9v1snIscua2PzesuxYS4IYKYrq8dSfjbnzT4P/A=";
+    tag = "library-v${finalAttrs.version}";
+    hash = "sha256-qXvp0tP+KoSdm+Hbq+TAFodvEJK8M0x1YrZiMYv5CPY=";
   };
 
   build-system = [ setuptools ];
@@ -29,12 +29,12 @@ buildPythonPackage (finalAttrs: {
     pytestCheckHook
   ];
 
-  # The other tests are for the bundled Home Assistant integration
-  pytestFlags = [
-    "tests/test_client.py"
-    "tests/test_models.py"
-    "tests/test_protocol.py"
-  ];
+  preCheck = ''
+    # specific to the custom component tests
+    rm tests/conftest.py
+  '';
+
+  enabledTestPaths = [ "tests/library" ];
 
   pythonImportsCheck = [ "besen" ];
 
