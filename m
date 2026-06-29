From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.pwlf: modernize buildPythonPackage arguments
Date: Mon, 29 Jun 2026 07:37:49 +0000
Message-ID: <536564.patch.9196e24949eb@nixpkgs.nixlore.dev>
In-Reply-To: <536564@nixpkgs.nixlore.dev>
References: <536564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536564/commits/9196e24949eb0cb3b7df5f9f2324aab0de07e0ca
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pwlf/default.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pwlf/default.nix b/pkgs/development/python-modules/pwlf/default.nix
index af32fa29c70b..36c4e5c86336 100644
--- a/pkgs/development/python-modules/pwlf/default.nix
+++ b/pkgs/development/python-modules/pwlf/default.nix
@@ -2,10 +2,16 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+
+  # build-system
   setuptools,
+
+  # dependencies
   scipy,
   numpy,
   pydoe,
+
+  # tests
   unittestCheckHook,
 }:
 
@@ -21,11 +27,11 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-gN4AOmtezJ1310TVcKLsJ6rOtv0rGkQ6LjVluIeYEGQ=";
   };
 
-  nativeBuildInputs = [
+  build-system = [
     setuptools
   ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     scipy
     numpy
     pydoe
