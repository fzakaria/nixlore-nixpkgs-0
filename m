From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] python3Packages.beaker: use finalAttrs
Date: Tue, 24 Nov 2026 07:07:52 +0000
Message-ID: <592453.patch.8fcedead3e9a@nixpkgs.nixlore.dev>
In-Reply-To: <592453@nixpkgs.nixlore.dev>
References: <592453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592453/commits/8fcedead3e9a259b4b77e5295920d790090c79e2
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/beaker/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/beaker/default.nix b/pkgs/development/python-modules/beaker/default.nix
index 7c8cb7cbf50f..de382425c6bd 100644
--- a/pkgs/development/python-modules/beaker/default.nix
+++ b/pkgs/development/python-modules/beaker/default.nix
@@ -14,7 +14,7 @@
   setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "beaker";
   version = "1.14.1";
   pyproject = true;
@@ -22,7 +22,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "bbangert";
     repo = "beaker";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-LvpsknCAXVoRFCy1jlrlqeAPpHhEbtCXuQuBf+vBJDs=";
   };
 
@@ -46,7 +46,7 @@ buildPythonPackage rec {
     webtest
     pytestCheckHook
   ]
-  ++ lib.concatAttrValues optional-dependencies;
+  ++ lib.concatAttrValues finalAttrs.passthru.optional-dependencies;
 
   # Can not run memcached tests because it immediately tries to connect.
   # Disable external tests because they need to connect to a live database.
@@ -60,9 +60,9 @@ buildPythonPackage rec {
   meta = {
     description = "Session and Caching library with WSGI Middleware";
     homepage = "https://github.com/bbangert/beaker";
-    changelog = "https://github.com/bbangert/beaker/blob/${version}/CHANGELOG";
+    changelog = "https://github.com/bbangert/beaker/blob/${finalAttrs.version}/CHANGELOG";
     license = lib.licenses.bsd3;
     maintainers = [ ];
     knownVulnerabilities = [ "CVE-2013-7489" ];
   };
-}
+})
