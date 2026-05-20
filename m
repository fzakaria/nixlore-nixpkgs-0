From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] dehinter: migrate to pyproject
Date: Wed, 20 May 2026 20:55:52 +0000
Message-ID: <522376.patch.e4a7e36932ea@nixpkgs.nixlore.dev>
In-Reply-To: <522376@nixpkgs.nixlore.dev>
References: <522376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522376/commits/e4a7e36932eadf0cba01cb0919738544b168fd5e
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dehinter/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/dehinter/default.nix b/pkgs/development/python-modules/dehinter/default.nix
index 21eba3ec6309..221c4e226d12 100644
--- a/pkgs/development/python-modules/dehinter/default.nix
+++ b/pkgs/development/python-modules/dehinter/default.nix
@@ -4,12 +4,13 @@
   fetchFromGitHub,
   fonttools,
   pytestCheckHook,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "dehinter";
   version = "4.0.0";
-  format = "setuptools";
+  pyproject = true;
 
   # PyPI source tarballs omit tests, fetch from Github instead
   src = fetchFromGitHub {
@@ -19,6 +20,8 @@ buildPythonPackage rec {
     hash = "sha256-l988SW6OWKXzJK0WGAJZR/QDFvgnSir+5TwMMvFcOxg=";
   };
 
+  build-system = [ setuptools ];
+
   propagatedBuildInputs = [ fonttools ];
 
   nativeCheckInputs = [ pytestCheckHook ];
