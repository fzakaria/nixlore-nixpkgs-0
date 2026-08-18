From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 041/100] python3Packages.peewee-migrate: 1.15.0 -> 2.3.0
Date: Tue, 18 Aug 2026 19:11:56 +0000
Message-ID: <554025.patch.4f3c422fb655@nixpkgs.nixlore.dev>
In-Reply-To: <554025@nixpkgs.nixlore.dev>
References: <554025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554025/commits/4f3c422fb655a52fe115a1000be6aee1a26361c5
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/klen/peewee_migrate/compare/1.15.0...2.3.0

Changelog: https://github.com/klen/peewee_migrate/blob/2.3.0/Changelog
---
 .../python-modules/peewee-migrate/default.nix            | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/peewee-migrate/default.nix b/pkgs/development/python-modules/peewee-migrate/default.nix
index 5fac20c136bc..2f720ea38fea 100644
--- a/pkgs/development/python-modules/peewee-migrate/default.nix
+++ b/pkgs/development/python-modules/peewee-migrate/default.nix
@@ -17,14 +17,14 @@
 
 buildPythonPackage rec {
   pname = "peewee-migrate";
-  version = "1.15.0";
+  version = "2.3.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "klen";
     repo = "peewee_migrate";
     tag = version;
-    hash = "sha256-AFZW4vVHAuvdjA3t37YcOqVmwhZ1sU25L+YVP7BvMhQ=";
+    hash = "sha256-YWkEXTqzPVJbNK4117spYl8hOhu4kl7QhlXDONtlgSA=";
   };
 
   postPatch = ''
@@ -34,9 +34,9 @@ buildPythonPackage rec {
       --replace-fail "uv_build>=0.10.2,<0.11.0" uv_build
   '';
 
-  nativeBuildInputs = [ uv-build ];
+  build-system = [ uv-build ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     peewee
     click
   ];
@@ -51,6 +51,7 @@ buildPythonPackage rec {
   meta = {
     description = "Simple migration engine for Peewee";
     homepage = "https://github.com/klen/peewee_migrate";
+    changelog = "https://github.com/klen/peewee_migrate/blob/${version}/Changelog";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ hexa ];
   };
