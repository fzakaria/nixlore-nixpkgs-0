From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dcnnt: modernize derivation, switch to PEP517
Date: Tue, 03 Feb 2026 21:27:08 +0000
Message-ID: <486687.patch.015b71d7b8ff@nixpkgs.nixlore.dev>
In-Reply-To: <486687@nixpkgs.nixlore.dev>
References: <486687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486687/commits/015b71d7b8ffd353903cf95d2181a68e26d4f245
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dc/dcnnt/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/dc/dcnnt/package.nix b/pkgs/by-name/dc/dcnnt/package.nix
index 94b8eb16446f..b65a2077cd8a 100644
--- a/pkgs/by-name/dc/dcnnt/package.nix
+++ b/pkgs/by-name/dc/dcnnt/package.nix
@@ -7,14 +7,18 @@
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "dcnnt";
   version = "0.10.0";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
     hash = "sha256-73ZLgb5YcXlAOjbKLVv8oqgS6pstBdJxa7LFUgIHpUE=";
   };
 
-  propagatedBuildInputs = with python3Packages; [
+  build-system = [
+    python3Packages.setuptools
+  ];
+
+  dependencies = with python3Packages; [
     pycryptodome
   ];
 
