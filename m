From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.python-roborock: 7.12.0 -> 7.12.1
Date: Sat, 10 Oct 2026 10:59:03 +0000
Message-ID: <572452.patch.8244f81eb84d@nixpkgs.nixlore.dev>
In-Reply-To: <572452@nixpkgs.nixlore.dev>
References: <572452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572452/commits/8244f81eb84da28e77dca11405a74631638b5643
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/Python-roborock/python-roborock/blob/v7.12.1/CHANGELOG.md
---
 pkgs/development/python-modules/python-roborock/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-roborock/default.nix b/pkgs/development/python-modules/python-roborock/default.nix
index 0fe31bd81f44..d442cfbd461d 100644
--- a/pkgs/development/python-modules/python-roborock/default.nix
+++ b/pkgs/development/python-modules/python-roborock/default.nix
@@ -23,18 +23,19 @@
   click-shell,
   syrupy,
   writableTmpDirAsHomeHook,
+  zmqtt,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "python-roborock";
-  version = "7.12.0";
+  version = "7.12.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Python-roborock";
     repo = "python-roborock";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-svgKXclEGIUZT61fnk0u/dV6mSJkMNuC8aXJNH+6D+k=";
+    hash = "sha256-ZOCUCMaVpn45c6ZWYv/qNQMIeC43C3JdrJGzFBYuY84=";
   };
 
   pythonRelaxDeps = [
@@ -70,6 +71,7 @@ buildPythonPackage (finalAttrs: {
     pytestCheckHook
     syrupy
     writableTmpDirAsHomeHook
+    zmqtt
   ]
   ++ lib.concatAttrValues finalAttrs.passthru.optional-dependencies;
 
