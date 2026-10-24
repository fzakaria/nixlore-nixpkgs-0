From: "Florian Brandes" <florian.brandes@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] python3Packages.flask-security: 5.8.2 -> 5.9.4
Date: Sat, 24 Oct 2026 18:33:53 +0000
Message-ID: <578423.patch.f52dfed9e824@nixpkgs.nixlore.dev>
In-Reply-To: <578423@nixpkgs.nixlore.dev>
References: <578423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578423/commits/f52dfed9e824468700c4ed63cc4d7af26e50daad
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pallets-eco/flask-security/compare/pallets-eco:6fde5dd...pallets-eco:2dd0553
Changelog: https://github.com/pallets-eco/flask-security/blob/main/CHANGES.rst

Security fixes:
Fixes: GHSA-9cff-vx96-fwpv
Fixes: GHSA-vm9m-262m-x92p
Fixes: GHSA-xmfm-chhh-ch9j
Fixes: GHSA-ccgp-pv8r-95wm
Fixes: GHSA-f66q-9rf6-8795
Fixes: GHSA-xmfm-chhh-ch9j
Fixes: GHSA-ccgp-pv8r-95wm

Signed-off-by: Florian Brandes <florian.brandes@posteo.de>
---
 .../python-modules/flask-security/default.nix            | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/flask-security/default.nix b/pkgs/development/python-modules/flask-security/default.nix
index 70f7f543996c..2a04e64456fe 100644
--- a/pkgs/development/python-modules/flask-security/default.nix
+++ b/pkgs/development/python-modules/flask-security/default.nix
@@ -13,6 +13,7 @@
   bcrypt,
   bleach,
   flask-mail,
+  nh3,
 
   # extras: fsqla
   flask-sqlalchemy,
@@ -51,14 +52,14 @@
 
 buildPythonPackage rec {
   pname = "flask-security";
-  version = "5.8.2";
+  version = "5.9.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pallets-eco";
     repo = "flask-security";
     tag = version;
-    hash = "sha256-WRhQqSSlPKqY/NxqPCG3izYy782vCq6JGRzReL8Qwqw=";
+    hash = "sha256-rDUOVMgW56E8XS057RYH62EiZaEXQCn6JpGNqB0LZxs=";
   };
 
   build-system = [ flit-core ];
@@ -82,8 +83,8 @@ buildPythonPackage rec {
     common = [
       argon2-cffi
       bcrypt
-      bleach
       flask-mail
+      nh3
     ];
     fsqla = [
       flask-sqlalchemy
@@ -114,7 +115,7 @@ buildPythonPackage rec {
   ++ optional-dependencies.mfa;
 
   preCheck = ''
-    pybabel compile --domain flask_security -d flask_security/translations
+    pybabel compile --domain flask_security -d tests/translations
   '';
 
   disabledTests = [
