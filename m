From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python313Packages.python-fx: disable failing tests
Date: Fri, 29 Aug 2025 20:24:17 +0000
Message-ID: <438375.patch.a4ebe2ee6fc3@nixpkgs.nixlore.dev>
In-Reply-To: <438375@nixpkgs.nixlore.dev>
References: <438375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438375/commits/a4ebe2ee6fc371e287b4a198b4a6bec011eb581d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/python-fx/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/python-fx/default.nix b/pkgs/development/python-modules/python-fx/default.nix
index 2f63ca723426..7934e0c15312 100644
--- a/pkgs/development/python-modules/python-fx/default.nix
+++ b/pkgs/development/python-modules/python-fx/default.nix
@@ -45,6 +45,10 @@ buildPythonPackage rec {
     rm src/pyfx/model/common/jsonpath/*.py # upstream checks in generated files, remove to ensure they were regenerated
     antlr -Dlanguage=Python3 -visitor src/pyfx/model/common/jsonpath/*.g4
     rm src/pyfx/model/common/jsonpath/*.{g4,interp,tokens} # no need to install
+
+    # https://github.com/cielong/pyfx/pull/148
+    substituteInPlace src/pyfx/view/common/frame.py \
+      --replace-fail "self.__super.__init__()" "super().__init__()"
   '';
 
   pythonRelaxDeps = true;
