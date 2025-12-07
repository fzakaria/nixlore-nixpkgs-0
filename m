From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.arelle: 2.37.72 -> 2.38.4
Date: Sun, 07 Dec 2025 05:46:38 +0000
Message-ID: <468622.patch.4e5732a6fe1b@nixpkgs.nixlore.dev>
In-Reply-To: <468622@nixpkgs.nixlore.dev>
References: <468622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468622/commits/4e5732a6fe1b4fabb7257bf38f60ee7909737f69
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/arelle/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/arelle/default.nix b/pkgs/development/python-modules/arelle/default.nix
index 1f78aed68688..38991163e868 100644
--- a/pkgs/development/python-modules/arelle/default.nix
+++ b/pkgs/development/python-modules/arelle/default.nix
@@ -52,14 +52,14 @@
 
 buildPythonPackage rec {
   pname = "arelle${lib.optionalString (!gui) "-headless"}";
-  version = "2.37.72";
+  version = "2.38.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Arelle";
     repo = "Arelle";
     tag = version;
-    hash = "sha256-wytYETzntY1sGHgXua/MOkceiNKjr5qddAGWPMJni98=";
+    hash = "sha256-ngFhY6yngr2OVQ6gsdpk5UAhzIpIrwiw+S+HK3oqfec=";
   };
 
   outputs = [
@@ -104,6 +104,7 @@ buildPythonPackage rec {
   optional-dependencies = {
     crypto = [ pycryptodome ];
     db = [
+      # cx-oracle # Unfree
       pg8000
       pymysql
       pyodbc
@@ -117,6 +118,7 @@ buildPythonPackage rec {
     ];
     esef = [ tinycss2 ];
     objectmaker = [ graphviz ];
+    # viewer = [ ixbrl-viewer ]; # Not yet packaged
     webserver = [
       cheroot
       tornado
