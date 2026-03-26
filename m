From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.pyarlo: fix build
Date: Thu, 26 Mar 2026 10:29:43 +0000
Message-ID: <503700.patch.7d321455dbcf@nixpkgs.nixlore.dev>
In-Reply-To: <503700@nixpkgs.nixlore.dev>
References: <503700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503700/commits/7d321455dbcf178452cc43a908301e8bb21cbe1a
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyarlo/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyarlo/default.nix b/pkgs/development/python-modules/pyarlo/default.nix
index 3b2b78843416..9857448333cc 100644
--- a/pkgs/development/python-modules/pyarlo/default.nix
+++ b/pkgs/development/python-modules/pyarlo/default.nix
@@ -6,13 +6,14 @@
   pytestCheckHook,
   requests,
   requests-mock,
+  setuptools,
   sseclient-py,
 }:
 
 buildPythonPackage rec {
   pname = "pyarlo";
   version = "0.2.4";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "tchellomello";
@@ -21,7 +22,9 @@ buildPythonPackage rec {
     sha256 = "0pp7y2llk4xnf6zh57j5xas0gw5zqm42qaqssd8p4qa3g5rds8k3";
   };
 
-  propagatedBuildInputs = [
+  build-system = [ setuptools ];
+
+  dependencies = [
     requests
     sseclient-py
   ];
