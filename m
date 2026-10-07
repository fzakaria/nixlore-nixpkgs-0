From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.pyvo: ignore DeprecationWarning
Date: Wed, 07 Oct 2026 05:59:39 +0000
Message-ID: <571191.patch.0ba2ffe6057c@nixpkgs.nixlore.dev>
In-Reply-To: <571191@nixpkgs.nixlore.dev>
References: <571191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571191/commits/0ba2ffe6057c28bdbcb0dc2600a25699d034046a
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyvo/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/pyvo/default.nix b/pkgs/development/python-modules/pyvo/default.nix
index ebbc6e1a96ca..867afdd66def 100644
--- a/pkgs/development/python-modules/pyvo/default.nix
+++ b/pkgs/development/python-modules/pyvo/default.nix
@@ -39,6 +39,11 @@ buildPythonPackage (finalAttrs: {
     requests-mock
   ];
 
+  pytestFlags = [
+    "-o"
+    "filterwarnings=ignore::astropy.utils.exceptions.AstropyDeprecationWarning"
+  ];
+
   disabledTestPaths = [
     # touches network
     "pyvo/dal/tests/test_datalink.py"
