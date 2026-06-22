From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.wsgiproxy2: migrate to pyproject
Date: Mon, 22 Jun 2026 16:01:29 +0000
Message-ID: <534288.patch.cfb8e9f11a65@nixpkgs.nixlore.dev>
In-Reply-To: <534288@nixpkgs.nixlore.dev>
References: <534288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534288/commits/cfb8e9f11a65dbf27c857777c2fb5a9ce6030504
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/wsgiproxy2/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/wsgiproxy2/default.nix b/pkgs/development/python-modules/wsgiproxy2/default.nix
index 67710114174c..9ad58875dd1b 100644
--- a/pkgs/development/python-modules/wsgiproxy2/default.nix
+++ b/pkgs/development/python-modules/wsgiproxy2/default.nix
@@ -2,13 +2,14 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  setuptools,
   webob,
 }:
 
 buildPythonPackage rec {
   pname = "wsgiproxy2";
   version = "0.5.1";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "gawel";
@@ -17,7 +18,9 @@ buildPythonPackage rec {
     hash = "sha256-ouofw3cBQzBwSh3Pdtdl7KI2pg/T/z3qoh8zoeiKiSs=";
   };
 
-  propagatedBuildInputs = [ webob ];
+  build-system = [ setuptools ];
+
+  dependencies = [ webob ];
 
   # Circular dependency on webtest
   doCheck = false;
