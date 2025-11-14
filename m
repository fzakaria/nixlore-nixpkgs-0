From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/11] python3Packages.cronsim: 2.6 -> 2.7
Date: Fri, 14 Nov 2025 22:43:57 +0000
Message-ID: <461743.patch.6f5d8c2782bf@nixpkgs.nixlore.dev>
In-Reply-To: <461743@nixpkgs.nixlore.dev>
References: <461743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461743/commits/6f5d8c2782bf4fb102ee79f9181bc7c0c8aa6d20
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/cuu508/cronsim/compare/2.6...2.7
---
 pkgs/development/python-modules/cronsim/default.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/cronsim/default.nix b/pkgs/development/python-modules/cronsim/default.nix
index d63b04f84d52..6793c4772a08 100644
--- a/pkgs/development/python-modules/cronsim/default.nix
+++ b/pkgs/development/python-modules/cronsim/default.nix
@@ -2,24 +2,24 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  setuptools,
   pytestCheckHook,
-  pythonOlder,
 }:
 
 buildPythonPackage rec {
   pname = "cronsim";
-  version = "2.6";
-  format = "setuptools";
-
-  disabled = pythonOlder "3.7";
+  version = "2.7";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "cuu508";
     repo = "cronsim";
     tag = version;
-    hash = "sha256-WJ3v2cqAKZkXp1u8xJ0aFuyHPq0gn24DRxpnq5cH/90=";
+    hash = "sha256-9TextQcZAX5Ri6cc+Qd4T+u8XjxriqoTsy/9/G8XDAM=";
   };
 
+  build-system = [ setuptools ];
+
   nativeCheckInputs = [ pytestCheckHook ];
 
   pythonImportsCheck = [ "cronsim" ];
