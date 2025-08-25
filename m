From: "Sergey Volkov" <taranarmo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pygls: 1.3.1 -> 2.0.0a6
Date: Mon, 25 Aug 2025 07:59:16 +0000
Message-ID: <436711.patch.d3989e8f73b9@nixpkgs.nixlore.dev>
In-Reply-To: <436711@nixpkgs.nixlore.dev>
References: <436711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436711/commits/d3989e8f73b9159a33c330946f2c44a381d900de
X-GitHub-Login: taranarmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pygls/default.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/pygls/default.nix b/pkgs/development/python-modules/pygls/default.nix
index 1fe85fb172f9..e8da07d350e8 100644
--- a/pkgs/development/python-modules/pygls/default.nix
+++ b/pkgs/development/python-modules/pygls/default.nix
@@ -14,7 +14,7 @@
 
 buildPythonPackage rec {
   pname = "pygls";
-  version = "1.3.1";
+  version = "2.0.0a6";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
@@ -23,19 +23,18 @@ buildPythonPackage rec {
     owner = "openlawlibrary";
     repo = "pygls";
     tag = "v${version}";
-    hash = "sha256-AvrGoQ0Be1xKZhFn9XXYJpt5w+ITbDbj6NFZpaDPKao=";
+    hash = "sha256-S3MKg9zkjf6SXhLzUBgy3HvPkLQPgA57Ne9fqW3GHYo=";
   };
 
   pythonRelaxDeps = [
-    # https://github.com/openlawlibrary/pygls/pull/432
     "lsprotocol"
   ];
 
-  nativeBuildInputs = [
+  build-system = [
     poetry-core
   ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     lsprotocol
     typeguard
   ];
