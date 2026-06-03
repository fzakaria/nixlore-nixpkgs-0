From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.authres: migrate to pyproject
Date: Wed, 03 Jun 2026 15:00:17 +0000
Message-ID: <527608.patch.1aad70ceb485@nixpkgs.nixlore.dev>
In-Reply-To: <527608@nixpkgs.nixlore.dev>
References: <527608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527608/commits/1aad70ceb48556fdf419e4c2547222815bd6c6a5
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/authres/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/authres/default.nix b/pkgs/development/python-modules/authres/default.nix
index 8f7d14a0dd42..3d5268a70499 100644
--- a/pkgs/development/python-modules/authres/default.nix
+++ b/pkgs/development/python-modules/authres/default.nix
@@ -3,18 +3,21 @@
   fetchPypi,
   buildPythonPackage,
   python,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "authres";
   version = "1.2.0";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
     sha256 = "1dr5zpqnb54h4f5ax8334l1dcp8j9083d7v4vdi1xqkwmnavklck";
   };
 
+  build-system = [ setuptools ];
+
   checkPhase = ''
     # run doctests
     ${python.interpreter} -m authres
