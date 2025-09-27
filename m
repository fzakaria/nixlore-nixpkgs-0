From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python313Packages.ariadne: modernize
Date: Sat, 27 Sep 2025 08:18:03 +0000
Message-ID: <446574.patch.f5dbee708d57@nixpkgs.nixlore.dev>
In-Reply-To: <446574@nixpkgs.nixlore.dev>
References: <446574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446574/commits/f5dbee708d57170d704721cdb1ec35739902edc8
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ariadne/default.nix | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/ariadne/default.nix b/pkgs/development/python-modules/ariadne/default.nix
index 5bd7677dfd11..b279311510ae 100644
--- a/pkgs/development/python-modules/ariadne/default.nix
+++ b/pkgs/development/python-modules/ariadne/default.nix
@@ -9,7 +9,6 @@
   pytest-asyncio,
   pytest-mock,
   pytestCheckHook,
-  pythonOlder,
   python-multipart,
   starlette,
   syrupy,
@@ -22,8 +21,6 @@ buildPythonPackage rec {
   version = "0.26.2";
   pyproject = true;
 
-  disabled = pythonOlder "3.8";
-
   src = fetchFromGitHub {
     owner = "mirumee";
     repo = "ariadne";
@@ -35,9 +32,9 @@ buildPythonPackage rec {
 
   pythonRelaxDeps = [ "graphql-core" ];
 
-  nativeBuildInputs = [ hatchling ];
+  build-system = [ hatchling ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     graphql-core
     starlette
     typing-extensions
