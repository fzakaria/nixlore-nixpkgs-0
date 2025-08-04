From: "misilelab" <misileminecord@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.build: 1.2.2.post1 -> 1.3.0
Date: Mon, 04 Aug 2025 16:35:35 +0000
Message-ID: <430981.patch.8224920a141a@nixpkgs.nixlore.dev>
In-Reply-To: <430981@nixpkgs.nixlore.dev>
References: <430981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430981/commits/8224920a141abffdd7ec047978712478be1b5bb3
X-GitHub-Login: MisileLab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/pypa/build/blob/1.3.0/CHANGELOG.rst

Signed-off-by: misilelab <misileminecord@gmail.com>
---
 pkgs/development/python-modules/build/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/build/default.nix b/pkgs/development/python-modules/build/default.nix
index ae2fe86d38f6..3cee8e114862 100644
--- a/pkgs/development/python-modules/build/default.nix
+++ b/pkgs/development/python-modules/build/default.nix
@@ -21,7 +21,7 @@
 
 buildPythonPackage rec {
   pname = "build";
-  version = "1.2.2.post1";
+  version = "1.3.0";
   format = "pyproject";
 
   disabled = pythonOlder "3.7";
@@ -29,8 +29,8 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "pypa";
     repo = "build";
-    rev = "refs/tags/${version}";
-    hash = "sha256-PHS7CjdKo5u4VTpbo409zLQAOmslV9bX0j0S83Gdv1U=";
+    tag = version;
+    hash = "sha256-w2YKQzni8e6rpnQJH2J0bHzRigjWOlWiI8Po5d3ZqS8=";
   };
 
   postPatch = ''
@@ -107,7 +107,7 @@ buildPythonPackage rec {
       is a simple build tool and does not perform any dependency management.
     '';
     homepage = "https://github.com/pypa/build";
-    changelog = "https://github.com/pypa/build/blob/${version}/CHANGELOG.rst";
+    changelog = "https://github.com/pypa/build/blob/${src.tag}/CHANGELOG.rst";
     license = licenses.mit;
     maintainers = [ maintainers.fab ];
     teams = [ teams.python ];
