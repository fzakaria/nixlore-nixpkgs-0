From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.typish: migrate to pyproject
Date: Sat, 25 Jul 2026 15:39:41 +0000
Message-ID: <545643.patch.c37f79963981@nixpkgs.nixlore.dev>
In-Reply-To: <545643@nixpkgs.nixlore.dev>
References: <545643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545643/commits/c37f79963981d1717eb1607d39a54cb44f4342d1
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/typish/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/typish/default.nix b/pkgs/development/python-modules/typish/default.nix
index 08b39edf9677..ae67b8b3ca0e 100644
--- a/pkgs/development/python-modules/typish/default.nix
+++ b/pkgs/development/python-modules/typish/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  setuptools,
   numpy,
   pytestCheckHook,
   pythonAtLeast,
@@ -10,7 +11,7 @@
 buildPythonPackage rec {
   pname = "typish";
   version = "1.9.3";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ramonhagenaars";
@@ -19,6 +20,8 @@ buildPythonPackage rec {
     hash = "sha256-LnOg1dVs6lXgPTwRYg7uJ3LCdExYrCxS47UEJxKHhVU=";
   };
 
+  build-system = [ setuptools ];
+
   # Tests fail on Python 3.14
   # TypeError: 'member_descriptor' object is not iterable
   disabled = pythonAtLeast "3.14";
