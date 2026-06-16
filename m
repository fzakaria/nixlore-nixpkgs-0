From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.warrant: migrate to pyproject
Date: Tue, 16 Jun 2026 12:10:49 +0000
Message-ID: <532301.patch.19efbb6d63ca@nixpkgs.nixlore.dev>
In-Reply-To: <532301@nixpkgs.nixlore.dev>
References: <532301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532301/commits/19efbb6d63cabf9e4b3ecd86ce7f132eefc622be
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/warrant/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/warrant/default.nix b/pkgs/development/python-modules/warrant/default.nix
index 72429ff6540b..47cfa4049ed8 100644
--- a/pkgs/development/python-modules/warrant/default.nix
+++ b/pkgs/development/python-modules/warrant/default.nix
@@ -3,6 +3,7 @@
   buildPythonPackage,
   fetchFromGitHub,
   fetchpatch,
+  setuptools,
   mock,
   boto3,
   envs,
@@ -13,7 +14,7 @@
 buildPythonPackage {
   pname = "warrant";
   version = "0.6.1";
-  format = "setuptools";
+  pyproject = true;
 
   # move to fetchPyPi when https://github.com/capless/warrant/issues/97 is fixed
   src = fetchFromGitHub {
@@ -31,6 +32,8 @@ buildPythonPackage {
     })
   ];
 
+  build-system = [ setuptools ];
+
   # this needs to go when 0.6.2 or later is released
   postPatch = ''
     substituteInPlace requirements.txt \
@@ -39,7 +42,7 @@ buildPythonPackage {
 
   nativeCheckInputs = [ mock ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     boto3
     envs
     python-jose
