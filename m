From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.flask-sqlalchemy-lite: 0.1.0 -> 0.2.0
Date: Sun, 16 Nov 2025 01:49:45 +0000
Message-ID: <462112.patch.81ee491a484b@nixpkgs.nixlore.dev>
In-Reply-To: <462112@nixpkgs.nixlore.dev>
References: <462112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462112/commits/81ee491a484b16ce3f5780c55b335b8753bfccca
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pallets-eco/flask-sqlalchemy-lite/compare/0.1.0...0.2.0

Changelog: https://github.com/pallets-eco/flask-sqlalchemy-lite/blob/0.2.0/CHANGES.md
---
 .../flask-sqlalchemy-lite/default.nix             | 15 +++------------
 1 file changed, 3 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/flask-sqlalchemy-lite/default.nix b/pkgs/development/python-modules/flask-sqlalchemy-lite/default.nix
index 7e0f0ba603cb..df55e53a65b6 100644
--- a/pkgs/development/python-modules/flask-sqlalchemy-lite/default.nix
+++ b/pkgs/development/python-modules/flask-sqlalchemy-lite/default.nix
@@ -2,7 +2,6 @@
   aiosqlite,
   buildPythonPackage,
   fetchFromGitHub,
-  fetchpatch2,
   flask,
   flit-core,
   lib,
@@ -12,24 +11,16 @@
 
 buildPythonPackage rec {
   pname = "flask-sqlalchemy-lite";
-  version = "0.1.0";
+  version = "0.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pallets-eco";
     repo = "flask-sqlalchemy-lite";
     tag = version;
-    hash = "sha256-LpdPp5Gp74DSJqD1DJqwNeaMKdN5pEAUkxnKGYZcVis=";
+    hash = "sha256-c7lTxihlW48bj9+pU2uq2V/dQrZCi5kq2gWdFhipQGE=";
   };
 
-  patches = [
-    # fix python3.13 compat
-    (fetchpatch2 {
-      url = "https://github.com/pallets-eco/flask-sqlalchemy-lite/commit/b4117beaa6caa0a5945d6e3451db8b80dc4cc8cf.patch?full_index=1";
-      hash = "sha256-zCeUWB3iuKqco030pULaRpRsIOpSRz9+VYxI/RQhIyw=";
-    })
-  ];
-
   build-system = [ flit-core ];
 
   dependencies = [
@@ -47,7 +38,7 @@ buildPythonPackage rec {
   ];
 
   meta = {
-    changelog = "https://github.com/pallets-eco/flask-sqlalchemy-lite/blob/${src.rev}/CHANGES.md";
+    changelog = "https://github.com/pallets-eco/flask-sqlalchemy-lite/blob/${src.tag}/CHANGES.md";
     description = "Integrate SQLAlchemy with Flask";
     homepage = "https://github.com/pallets-eco/flask-sqlalchemy-lite";
     license = lib.licenses.mit;
