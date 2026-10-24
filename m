From: "Florian Brandes" <florian.brandes@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] python3Packages.flask-security: fix build with
Date: Sat, 24 Oct 2026 18:33:56 +0000
Message-ID: <578423.patch.05842350d635@nixpkgs.nixlore.dev>
In-Reply-To: <578423@nixpkgs.nixlore.dev>
References: <578423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578423/commits/05842350d6354ea03ad8474df6f5fcdeea0e336e
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

newer wtforms

Signed-off-by: Florian Brandes <florian.brandes@posteo.de>
---
 pkgs/development/python-modules/flask-security/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/flask-security/default.nix b/pkgs/development/python-modules/flask-security/default.nix
index 70f7f543996c..cebef2c3aafd 100644
--- a/pkgs/development/python-modules/flask-security/default.nix
+++ b/pkgs/development/python-modules/flask-security/default.nix
@@ -117,6 +117,9 @@ buildPythonPackage rec {
     pybabel compile --domain flask_security -d flask_security/translations
   '';
 
+  pytestFlags = [
+    "-Wignore::DeprecationWarning"
+  ];
   disabledTests = [
     # needs /etc/resolv.conf
     "test_login_email_whatever"
