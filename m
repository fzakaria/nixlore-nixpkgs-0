From: "Alexander Sieg" <alex@xanderio.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] odoo18: switch to pypdf
Date: Wed, 08 Apr 2026 09:21:25 +0000
Message-ID: <507834.patch.24c6ca861871@nixpkgs.nixlore.dev>
In-Reply-To: <507834@nixpkgs.nixlore.dev>
References: <507834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507834/commits/24c6ca86187114ffbb9ccc1327b0592fb48ccdf7
X-GitHub-Login: xanderio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/od/odoo18/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/od/odoo18/package.nix b/pkgs/by-name/od/odoo18/package.nix
index af443693db23..239e06fd092c 100644
--- a/pkgs/by-name/od/odoo18/package.nix
+++ b/pkgs/by-name/od/odoo18/package.nix
@@ -35,6 +35,8 @@ python.pkgs.buildPythonApplication rec {
     }"
   ];
 
+  pythonRemoveDeps = [ "PyPDF2" ];
+
   build-system = with python.pkgs; [
     setuptools
     distutils
@@ -57,6 +59,7 @@ python.pkgs.buildPythonApplication rec {
     jinja2
     libsass
     lxml
+    lxml-html-clean
     markupsafe
     num2words
     ofxparse
@@ -68,7 +71,7 @@ python.pkgs.buildPythonApplication rec {
     psycopg2
     pydot
     pyopenssl
-    pypdf2
+    pypdf
     pyserial
     python-dateutil
     python-ldap
