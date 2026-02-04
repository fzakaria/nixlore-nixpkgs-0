From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.msgspec: enable tests
Date: Wed, 04 Feb 2026 11:39:31 +0000
Message-ID: <486895.patch.0f594fac96e6@nixpkgs.nixlore.dev>
In-Reply-To: <486895@nixpkgs.nixlore.dev>
References: <486895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486895/commits/0f594fac96e6f35dd5d711ca700c2732187dbff4
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/msgspec/default.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/msgspec/default.nix b/pkgs/development/python-modules/msgspec/default.nix
index 2120bed89958..c22c2630b14d 100644
--- a/pkgs/development/python-modules/msgspec/default.nix
+++ b/pkgs/development/python-modules/msgspec/default.nix
@@ -11,6 +11,7 @@
   pre-commit,
   pyright,
   pytest,
+  pytestCheckHook,
   pyyaml,
   setuptools,
   setuptools-scm,
@@ -68,8 +69,12 @@ buildPythonPackage rec {
     yaml = [ pyyaml ];
   };
 
-  # Requires libasan to be accessible
-  doCheck = false;
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  # `tests/typing` runs type checkers
+  enabledTestPaths = [ "tests/unit" ];
 
   pythonImportsCheck = [ "msgspec" ];
 
