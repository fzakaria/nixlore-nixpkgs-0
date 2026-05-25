From: "SkohTV" <contact@skoh.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/24] python3Packages.vidstab: migrate to pyproject
Date: Mon, 25 May 2026 15:41:37 +0000
Message-ID: <524064.patch.0c1281b23fe7@nixpkgs.nixlore.dev>
In-Reply-To: <524064@nixpkgs.nixlore.dev>
References: <524064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524064/commits/0c1281b23fe7c58e4a1a8f6f8212bbb50afc98c1
X-GitHub-Login: SkohTV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/vidstab/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/vidstab/default.nix b/pkgs/development/python-modules/vidstab/default.nix
index d216f69ac3bd..9a46eb3565f0 100644
--- a/pkgs/development/python-modules/vidstab/default.nix
+++ b/pkgs/development/python-modules/vidstab/default.nix
@@ -7,19 +7,22 @@
   imutils,
   progress,
   matplotlib,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   version = "1.7.4";
-  format = "setuptools";
   pname = "vidstab";
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
     sha256 = "865c4a097e2a8527aa8bfc96ab0bcc0d280a88cc93eabcc36531268f5d343ce1";
   };
 
-  propagatedBuildInputs = [
+  build-system = [ setuptools ];
+
+  dependencies = [
     numpy
     pandas
     imutils
