From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 048/100] python3Packages.strawberry-graphql-django: fix version metadata
Date: Tue, 14 Jul 2026 15:39:18 +0000
Message-ID: <541843.patch.b1e4cc5d5db9@nixpkgs.nixlore.dev>
In-Reply-To: <541843@nixpkgs.nixlore.dev>
References: <541843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541843/commits/b1e4cc5d5db90e80a578bab3aee3f3dcbe80588f
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/strawberry-graphql-django/default.nix     | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/strawberry-graphql-django/default.nix b/pkgs/development/python-modules/strawberry-graphql-django/default.nix
index 04a0776e3108..54a467314af6 100644
--- a/pkgs/development/python-modules/strawberry-graphql-django/default.nix
+++ b/pkgs/development/python-modules/strawberry-graphql-django/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  pyprojectVersionPatchHook,
 
   # build-system
   hatchling,
@@ -49,6 +50,10 @@ buildPythonPackage rec {
     echo 'STATIC_URL = "static/"' >> tests/django_settings.py
   '';
 
+  nativeBuildInputs = [
+    pyprojectVersionPatchHook
+  ];
+
   build-system = [
     hatchling
   ];
