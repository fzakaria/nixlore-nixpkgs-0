From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.clintermission: migrate to pyproject
Date: Tue, 09 Jun 2026 05:26:41 +0000
Message-ID: <529775.patch.1829df66e856@nixpkgs.nixlore.dev>
In-Reply-To: <529775@nixpkgs.nixlore.dev>
References: <529775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529775/commits/1829df66e85615212c6552fb9a346eb96aebd95e
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/clintermission/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/clintermission/default.nix b/pkgs/development/python-modules/clintermission/default.nix
index dbe1387a9ee8..e10ab8ff67ce 100644
--- a/pkgs/development/python-modules/clintermission/default.nix
+++ b/pkgs/development/python-modules/clintermission/default.nix
@@ -2,13 +2,14 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  setuptools,
   prompt-toolkit,
 }:
 
 buildPythonPackage rec {
   pname = "clintermission";
   version = "0.3.1";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "sebageek";
@@ -17,7 +18,9 @@ buildPythonPackage rec {
     hash = "sha256-e7C9IDr+mhVSfU8lMywjX1BYwFo/qegPNzabak7UPcY=";
   };
 
-  propagatedBuildInputs = [ prompt-toolkit ];
+  build-system = [ setuptools ];
+
+  dependencies = [ prompt-toolkit ];
 
   # repo contains no tests
   doCheck = false;
