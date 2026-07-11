From: "Lein Matsumaru" <applePrincess@applePrincess.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] python3Packages.sqlite-utils: modernize
Date: Sat, 11 Jul 2026 07:35:58 +0000
Message-ID: <540655.patch.47aa26a79037@nixpkgs.nixlore.dev>
In-Reply-To: <540655@nixpkgs.nixlore.dev>
References: <540655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540655/commits/47aa26a790372f0fc3f26c3a451e19722ee027d0
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/sqlite-utils/default.nix    | 18 ++++++++++--------
 1 file changed, 10 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/sqlite-utils/default.nix b/pkgs/development/python-modules/sqlite-utils/default.nix
index adda0b1e6696..b60e68605e07 100644
--- a/pkgs/development/python-modules/sqlite-utils/default.nix
+++ b/pkgs/development/python-modules/sqlite-utils/default.nix
@@ -1,7 +1,7 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
+  fetchFromGitHub,
   click,
   click-default-group,
   python-dateutil,
@@ -15,17 +15,19 @@
   sqlite-utils,
   setuptools,
 }:
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "sqlite-utils";
   version = "4.1.1";
   pyproject = true;
+  __structuredAttrs = true;
 
   build-system = [ setuptools ];
 
-  src = fetchPypi {
-    inherit version;
-    pname = "sqlite_utils";
-    hash = "sha256-z5fmILOUDNVByukRfMJK+WGm2kJhif22YvIPGVC6H0k=";
+  src = fetchFromGitHub {
+    owner = "simonw";
+    repo = "sqlite-utils";
+    tag = finalAttrs.version;
+    hash = "sha256-igf4d+5iyC+gYb9TL2JCNzTmTrCgRdR9gscTcfslDng=";
   };
 
   dependencies = [
@@ -51,11 +53,11 @@ buildPythonPackage rec {
     description = "Python CLI utility and library for manipulating SQLite databases";
     mainProgram = "sqlite-utils";
     homepage = "https://github.com/simonw/sqlite-utils";
-    changelog = "https://github.com/simonw/sqlite-utils/releases/tag/${version}";
+    changelog = "https://github.com/simonw/sqlite-utils/releases/tag/${finalAttrs.version}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [
       meatcar
       techknowlogick
     ];
   };
-}
+})
