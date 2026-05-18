From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.jfx-bridge: disable test_remote_inheritance on python 3.14
Date: Mon, 18 May 2026 14:19:29 +0000
Message-ID: <521602.patch.cf1d8616a0b6@nixpkgs.nixlore.dev>
In-Reply-To: <521602@nixpkgs.nixlore.dev>
References: <521602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521602/commits/cf1d8616a0b6b4aa8f21345f7718db0f1cbdcd0a
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/jfx-bridge/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/jfx-bridge/default.nix b/pkgs/development/python-modules/jfx-bridge/default.nix
index 2c261be4b96a..9e584acaee87 100644
--- a/pkgs/development/python-modules/jfx-bridge/default.nix
+++ b/pkgs/development/python-modules/jfx-bridge/default.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   pytestCheckHook,
   python,
+  pythonAtLeast,
   setuptools,
 }:
 
@@ -38,6 +39,10 @@ buildPythonPackage rec {
     "test_nonreturn_marker_local"
     # the mechanisms that hook into the python import machinery seem broken on newer python
     "TestBridgeHookImport"
+  ]
+  ++ lib.optionals (pythonAtLeast "3.14") [
+    # __classdictcell__ on the bridged class dict is rejected by 3.14's type()
+    "test_remote_inheritance"
   ];
 
   pythonImportsCheck = [ "jfx_bridge" ];
