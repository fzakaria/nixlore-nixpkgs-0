From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.pygdbmi: migrate to pyproject
Date: Fri, 22 May 2026 12:37:27 +0000
Message-ID: <523011.patch.be0d72f58a22@nixpkgs.nixlore.dev>
In-Reply-To: <523011@nixpkgs.nixlore.dev>
References: <523011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523011/commits/be0d72f58a2281032394f66f08e51152dfe8b36d
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pygdbmi/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pygdbmi/default.nix b/pkgs/development/python-modules/pygdbmi/default.nix
index b2ec99d38e46..b9d8b4fe4eeb 100644
--- a/pkgs/development/python-modules/pygdbmi/default.nix
+++ b/pkgs/development/python-modules/pygdbmi/default.nix
@@ -5,12 +5,13 @@
   fetchFromGitHub,
   gdb,
   pytest,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "pygdbmi";
   version = "0.11.0.0";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "cs01";
@@ -19,6 +20,8 @@ buildPythonPackage rec {
     hash = "sha256-JqEDN8Pg/JttyYQbwkxKkLYuxVnvV45VlClD23eaYyc=";
   };
 
+  build-system = [ setuptools ];
+
   nativeCheckInputs = [
     gdb
     pytest
@@ -27,7 +30,7 @@ buildPythonPackage rec {
   # tests require gcc for some reason
   doCheck = !stdenv.hostPlatform.isDarwin;
 
-  postPatch = ''
+  preCheck = ''
     # tries to execute flake8,
     # which is likely to break on flake8 updates
     echo "def main(): return 0" > tests/static_tests.py
