From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.amazon-ion: modernize
Date: Sat, 27 Sep 2025 08:11:12 +0000
Message-ID: <446573.patch.0fb1590db0a4@nixpkgs.nixlore.dev>
In-Reply-To: <446573@nixpkgs.nixlore.dev>
References: <446573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446573/commits/0fb1590db0a4223b1f9b3d37bad69169cf8a7847
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/amazon-ion/default.nix | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/amazon-ion/default.nix b/pkgs/development/python-modules/amazon-ion/default.nix
index f4819606c9c7..0d4a9bd1578b 100644
--- a/pkgs/development/python-modules/amazon-ion/default.nix
+++ b/pkgs/development/python-modules/amazon-ion/default.nix
@@ -7,7 +7,6 @@
   jsonconversion,
   pytestCheckHook,
   pytest_7,
-  pythonOlder,
   setuptools,
   six,
   tabulate,
@@ -18,8 +17,6 @@ buildPythonPackage rec {
   version = "0.13.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.7";
-
   src = fetchFromGitHub {
     owner = "amazon-ion";
     repo = "ion-python";
@@ -34,9 +31,9 @@ buildPythonPackage rec {
       --replace "'pytest-runner'," ""
   '';
 
-  nativeBuildInputs = [ setuptools ];
+  build-system = [ setuptools ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     jsonconversion
     six
   ];
