From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.baseline: migrate to pyproject
Date: Sat, 06 Jun 2026 08:06:11 +0000
Message-ID: <528697.patch.b5c46dfd8723@nixpkgs.nixlore.dev>
In-Reply-To: <528697@nixpkgs.nixlore.dev>
References: <528697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528697/commits/b5c46dfd87234d8ab26c791f63d59c7c6d0d4db1
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/baseline/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/baseline/default.nix b/pkgs/development/python-modules/baseline/default.nix
index febab740c93d..8a47d5b6b544 100644
--- a/pkgs/development/python-modules/baseline/default.nix
+++ b/pkgs/development/python-modules/baseline/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  setuptools,
   isPy3k,
   pytestCheckHook,
 }:
@@ -9,7 +10,7 @@
 buildPythonPackage {
   pname = "baseline";
   version = "1.2.1";
-  format = "setuptools";
+  pyproject = true;
   disabled = !isPy3k;
 
   src = fetchFromGitHub {
@@ -19,6 +20,8 @@ buildPythonPackage {
     sha256 = "0qjg46ipyfjflvjqzqr5p7iylwwqn2mhhrq952d01vi8wvfds10d";
   };
 
+  build-system = [ setuptools ];
+
   nativeCheckInputs = [ pytestCheckHook ];
 
   meta = {
