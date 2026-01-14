From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] peru: 1.3.4 -> 1.3.5
Date: Wed, 14 Jan 2026 11:52:43 +0000
Message-ID: <480017.patch.24c593c8c869@nixpkgs.nixlore.dev>
In-Reply-To: <480017@nixpkgs.nixlore.dev>
References: <480017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480017/commits/24c593c8c869c320b3fb70db465bac515bbb36ae
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/buildinspace/peru/releases/tag/1.3.5
---
 pkgs/by-name/pe/peru/package.nix | 19 +++++++++----------
 1 file changed, 9 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/pe/peru/package.nix b/pkgs/by-name/pe/peru/package.nix
index 1fb1543b5e34..da3e3ea5bdf4 100644
--- a/pkgs/by-name/pe/peru/package.nix
+++ b/pkgs/by-name/pe/peru/package.nix
@@ -4,21 +4,19 @@
   python3Packages,
 }:
 
-python3Packages.buildPythonApplication rec {
+python3Packages.buildPythonApplication (finalAttrs: {
   pname = "peru";
-  version = "1.3.4";
+  version = "1.3.5";
   pyproject = true;
 
-  disabled = python3Packages.pythonOlder "3.5";
-
   src = fetchFromGitHub {
     owner = "buildinspace";
     repo = "peru";
-    rev = version;
-    sha256 = "sha256-ubkDB/McG2Tp3s0K5PbL6QpHbpqRLAUSHa7v+u/n6hI=";
+    tag = finalAttrs.version;
+    hash = "sha256-RFf4JWjt5FqM3At0boBNmg4GStLehyxuueA8hCc0sxg=";
   };
 
-  build-system = with python3Packages; [ setuptools ];
+  build-system = with python3Packages; [ hatchling ];
 
   dependencies = with python3Packages; [
     pyyaml
@@ -31,11 +29,12 @@ python3Packages.buildPythonApplication rec {
   pythonImportsCheck = [ "peru" ];
 
   meta = {
-    homepage = "https://github.com/buildinspace/peru";
     description = "Tool for including other people's code in your projects";
+    homepage = "https://github.com/buildinspace/peru";
+    changelog = "https://github.com/buildinspace/peru/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
+    maintainers = [ ];
     platforms = lib.platforms.unix;
     mainProgram = "peru";
   };
-
-}
+})
