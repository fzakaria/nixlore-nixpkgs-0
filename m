From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/13] python3Packages.marshmallow-dataclass: remove superfluous pythonAtLeast
Date: Tue, 20 Jan 2026 06:52:48 +0000
Message-ID: <481858.patch.3677e88db0ed@nixpkgs.nixlore.dev>
In-Reply-To: <481858@nixpkgs.nixlore.dev>
References: <481858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481858/commits/3677e88db0ed9803a9dfd6b3ad36398367948316
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/marshmallow-dataclass/default.nix           | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/marshmallow-dataclass/default.nix b/pkgs/development/python-modules/marshmallow-dataclass/default.nix
index 8a725de16474..1638fb33e17a 100644
--- a/pkgs/development/python-modules/marshmallow-dataclass/default.nix
+++ b/pkgs/development/python-modules/marshmallow-dataclass/default.nix
@@ -4,7 +4,6 @@
   fetchFromGitHub,
   marshmallow,
   pytestCheckHook,
-  pythonAtLeast,
   setuptools,
   typeguard,
   typing-inspect,
@@ -39,7 +38,7 @@ buildPythonPackage rec {
     "-Wignore::DeprecationWarning"
   ];
 
-  disabledTests = lib.optionals (pythonAtLeast "3.10") [
+  disabledTests = [
     # TypeError: UserId is not a dataclass and cannot be turned into one.
     "test_newtype"
   ];
