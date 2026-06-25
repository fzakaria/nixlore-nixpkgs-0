From: "Timo Gottszky" <timogottszky+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] python3Packages.fuzzywuzzy: migrate to pyproject
Date: Thu, 25 Jun 2026 11:32:36 +0000
Message-ID: <535254.patch.ad6ca3966bdf@nixpkgs.nixlore.dev>
In-Reply-To: <535254@nixpkgs.nixlore.dev>
References: <535254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535254/commits/ad6ca3966bdfd626cc8ea1caa7d36ec2a094a3fd
X-GitHub-Login: Ambossmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/fuzzywuzzy/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/fuzzywuzzy/default.nix b/pkgs/development/python-modules/fuzzywuzzy/default.nix
index 03faeaf38a80..b6181f23f9af 100644
--- a/pkgs/development/python-modules/fuzzywuzzy/default.nix
+++ b/pkgs/development/python-modules/fuzzywuzzy/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchPypi,
+  setuptools,
   levenshtein,
   pycodestyle,
   hypothesis,
@@ -11,7 +12,7 @@
 buildPythonPackage (finalAttrs: {
   pname = "fuzzywuzzy";
   version = "0.18.0";
-  format = "setuptools";
+  pyproject = true;
 
   __structuredAttrs = true;
 
@@ -21,7 +22,10 @@ buildPythonPackage (finalAttrs: {
     sha256 = "1s00zn75y2dkxgnbw8kl8dw4p1mc77cv78fwfa4yb0274s96w0a5";
   };
 
-  propagatedBuildInputs = [ levenshtein ];
+  build-system = [ setuptools ];
+
+  dependencies = [ levenshtein ];
+
   nativeCheckInputs = [
     pycodestyle
     hypothesis
