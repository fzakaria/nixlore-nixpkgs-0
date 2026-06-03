From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.autologging: migrate to pyproject
Date: Wed, 03 Jun 2026 15:01:33 +0000
Message-ID: <527611.patch.018adeb9821b@nixpkgs.nixlore.dev>
In-Reply-To: <527611@nixpkgs.nixlore.dev>
References: <527611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527611/commits/018adeb9821b5df25eea0be5875ee05341e31133
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/autologging/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/autologging/default.nix b/pkgs/development/python-modules/autologging/default.nix
index c95735bb0ced..71e1184a5636 100644
--- a/pkgs/development/python-modules/autologging/default.nix
+++ b/pkgs/development/python-modules/autologging/default.nix
@@ -2,12 +2,13 @@
   lib,
   buildPythonPackage,
   fetchPypi,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "autologging";
   version = "1.3.2";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchPypi {
     pname = "Autologging";
@@ -16,6 +17,8 @@ buildPythonPackage rec {
     extension = "zip";
   };
 
+  build-system = [ setuptools ];
+
   meta = {
     homepage = "https://ninthtest.info/python-autologging/";
     description = "Easier logging and tracing for Python classes";
