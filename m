From: "klea" <klea@iwnp.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.mwclient: modernise
Date: Thu, 16 Jul 2026 22:46:33 +0000
Message-ID: <542741.patch.aa82506a572f@nixpkgs.nixlore.dev>
In-Reply-To: <542741@nixpkgs.nixlore.dev>
References: <542741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542741/commits/aa82506a572fee02e0a8f9f49df8b2d5b7be276e
X-GitHub-Login: notklea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/mwclient/default.nix | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/mwclient/default.nix b/pkgs/development/python-modules/mwclient/default.nix
index 51a51eb8a7f4..1cfdc81a741a 100644
--- a/pkgs/development/python-modules/mwclient/default.nix
+++ b/pkgs/development/python-modules/mwclient/default.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   hatchling,
   mock,
+  nix-update-script,
   pytest-cov-stub,
   pytestCheckHook,
   requests,
@@ -12,7 +13,7 @@
   six,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   version = "0.11.0-unstable-2026-05-15";
   pname = "mwclient";
   pyproject = true;
@@ -21,10 +22,10 @@ buildPythonPackage rec {
     owner = "mwclient";
     repo = "mwclient";
     rev = "87113730b1f41d8160057621bfd90ad88428f602";
-    sha256 = "sha256-R2erz4oo6111haxlc9zhpgWhihFjMT2Mg/kdWERzcp4=";
+    hash = "sha256-R2erz4oo6111haxlc9zhpgWhihFjMT2Mg/kdWERzcp4=";
   };
 
-  propagatedBuildInputs = [
+  dependencies = [
     requests
     requests-oauthlib
     six
@@ -43,10 +44,14 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "mwclient" ];
 
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version=branch" ];
+  };
+
   meta = {
     description = "Python client library to the MediaWiki API";
     license = lib.licenses.mit;
     homepage = "https://github.com/mwclient/mwclient";
     maintainers = [ lib.maintainers.klea ];
   };
-}
+})
