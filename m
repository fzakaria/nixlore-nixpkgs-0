From: "bepz" <bepz@bepz.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.i3-py: migrate to pyproject
Date: Sat, 18 Jul 2026 09:32:29 +0000
Message-ID: <543172.patch.e7f2d4132c36@nixpkgs.nixlore.dev>
In-Reply-To: <543172@nixpkgs.nixlore.dev>
References: <543172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543172/commits/e7f2d4132c36ffd4a58ce22957b19a2f67d36d85
X-GitHub-Login: bepz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/i3-py/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/i3-py/default.nix b/pkgs/development/python-modules/i3-py/default.nix
index 5cd1d9346768..d99fed832d2c 100644
--- a/pkgs/development/python-modules/i3-py/default.nix
+++ b/pkgs/development/python-modules/i3-py/default.nix
@@ -2,11 +2,12 @@
   lib,
   buildPythonPackage,
   fetchPypi,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   version = "0.6.4";
-  format = "setuptools";
+  pyproject = true;
   pname = "i3-py";
 
   src = fetchPypi {
@@ -17,6 +18,8 @@ buildPythonPackage rec {
   # no tests in tarball
   doCheck = false;
 
+  build-system = [ setuptools ];
+
   meta = {
     description = "Tools for i3 users and developers";
     homepage = "https://github.com/ziberna/i3-py";
