From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.clustershell: use fetchFromGitHub
Date: Sat, 14 Nov 2026 07:05:14 +0000
Message-ID: <587992.patch.88f0befc5852@nixpkgs.nixlore.dev>
In-Reply-To: <587992@nixpkgs.nixlore.dev>
References: <587992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587992/commits/88f0befc585224482b2877005386296234ecacd5
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/clustershell/default.nix           | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/clustershell/default.nix b/pkgs/development/python-modules/clustershell/default.nix
index 861f7827c1f2..2c63cf3d08a7 100644
--- a/pkgs/development/python-modules/clustershell/default.nix
+++ b/pkgs/development/python-modules/clustershell/default.nix
@@ -2,7 +2,7 @@
   stdenv,
   lib,
   buildPythonPackage,
-  fetchPypi,
+  fetchFromGitHub,
   setuptools,
   distutils,
   pyyaml,
@@ -19,10 +19,11 @@ buildPythonPackage (finalAttrs: {
   version = "1.10.1";
   pyproject = true;
 
-  src = fetchPypi {
-    pname = "clustershell";
-    inherit (finalAttrs) version;
-    hash = "sha256-snrwuqnRsQrGonKXALA+WieWyDjLtqrxkCaYImq56oo=";
+  src = fetchFromGitHub {
+    owner = "clustershell";
+    repo = "clustershell";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-ePHMyQNO2wig5rolPSQlezcrOJG4ehoRqZG1079EdVM=";
   };
 
   build-system = [
