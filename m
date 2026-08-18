From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.webexpythonsdk: add pyprojectVersionPatchHook
Date: Tue, 18 Aug 2026 22:21:20 +0000
Message-ID: <554089.patch.885e34d47352@nixpkgs.nixlore.dev>
In-Reply-To: <554089@nixpkgs.nixlore.dev>
References: <554089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554089/commits/885e34d47352d0b8f5b04b663dbe02ff8546a141
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/webexpythonsdk/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/webexpythonsdk/default.nix b/pkgs/development/python-modules/webexpythonsdk/default.nix
index 5246fce64424..96573dcbbb45 100644
--- a/pkgs/development/python-modules/webexpythonsdk/default.nix
+++ b/pkgs/development/python-modules/webexpythonsdk/default.nix
@@ -7,6 +7,7 @@
   requests-toolbelt,
   poetry-core,
   poetry-dynamic-versioning,
+  pyprojectVersionPatchHook,
 }:
 
 buildPythonPackage (finalAttrs: {
@@ -26,6 +27,8 @@ buildPythonPackage (finalAttrs: {
     poetry-dynamic-versioning
   ];
 
+  nativeBuildInputs = [ pyprojectVersionPatchHook ];
+
   dependencies = [
     pyjwt
     requests
