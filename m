From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.translatepy: migrate to pyproject
Date: Tue, 04 Aug 2026 16:04:57 +0000
Message-ID: <549189.patch.dd29a22242be@nixpkgs.nixlore.dev>
In-Reply-To: <549189@nixpkgs.nixlore.dev>
References: <549189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549189/commits/dd29a22242be17713c6ac423368639d8819212e5
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/translatepy/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/translatepy/default.nix b/pkgs/development/python-modules/translatepy/default.nix
index 80cc4b1afbf5..f2bebbf5ff83 100644
--- a/pkgs/development/python-modules/translatepy/default.nix
+++ b/pkgs/development/python-modules/translatepy/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  setuptools,
   requests,
   beautifulsoup4,
   pyuseragents,
@@ -13,7 +14,7 @@
 buildPythonPackage (finalAttrs: {
   pname = "translatepy";
   version = "2.3";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Animenosekai";
@@ -22,7 +23,9 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-cx5OeBrB8il8KrcyOmQbQ7VCXoaA5RP++oTTxCs/PcM=";
   };
 
-  propagatedBuildInputs = [
+  build-system = [ setuptools ];
+
+  dependencies = [
     requests
     beautifulsoup4
     pyuseragents
