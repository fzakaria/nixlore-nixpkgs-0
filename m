From: "Leona Maroni" <dev@leona.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.html5lib: add patches for pytest compatability, re-enable tests
Date: Fri, 26 Dec 2025 14:11:36 +0000
Message-ID: <474342.patch.f57ee24fa545@nixpkgs.nixlore.dev>
In-Reply-To: <474342@nixpkgs.nixlore.dev>
References: <474342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474342/commits/f57ee24fa5450e2df370c8dc7a5fd7d8e678993a
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/html5lib/default.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/html5lib/default.nix b/pkgs/development/python-modules/html5lib/default.nix
index e97badb44b03..e968047fcfd5 100644
--- a/pkgs/development/python-modules/html5lib/default.nix
+++ b/pkgs/development/python-modules/html5lib/default.nix
@@ -27,6 +27,15 @@ buildPythonPackage rec {
       url = "https://github.com/html5lib/html5lib-python/commit/2c19b9899ab3a3e8bd0ca35e5d78544334204169.patch";
       hash = "sha256-VGCeB6o2QO/skeCZs8XLPfgEYVOSRL8cCpG7ajbZWEs=";
     })
+    # support pytest >= 6 with newer python versions
+    (fetchpatch {
+      url = "https://github.com/html5lib/html5lib-python/commit/4a87368b71090f1432df6302f178c4babfcec93f.patch";
+      includes = [
+        "html5lib/tests/tokenizer.py"
+        "html5lib/tests/tree_construction.py"
+      ];
+      hash = "sha256-183wXCqX+8r8DEdWiBpRUGP0RI5tupWrDxiWebC4/LU=";
+    })
     # Fix compatability with Python 3.14
     # https://github.com/html5lib/html5lib-python/pull/583
     ./replace-ast-str.patch
@@ -37,8 +46,6 @@ buildPythonPackage rec {
     webencodings
   ];
 
-  # latest release not compatible with pytest 6
-  doCheck = true;
   nativeCheckInputs = [
     mock
     pytest-expect
