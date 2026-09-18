From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/21] python3Packages.x3dh: remove explicit strictDeps, modernize
Date: Fri, 18 Sep 2026 14:03:06 +0000
Message-ID: <564599.patch.fe0fe28e86a4@nixpkgs.nixlore.dev>
In-Reply-To: <564599@nixpkgs.nixlore.dev>
References: <564599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564599/commits/fe0fe28e86a4b9c768c4597c948dc7a279fa4efc
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/x3dh/default.nix | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/x3dh/default.nix b/pkgs/development/python-modules/x3dh/default.nix
index feb3ceaff8a9..25e0f7ccd2db 100644
--- a/pkgs/development/python-modules/x3dh/default.nix
+++ b/pkgs/development/python-modules/x3dh/default.nix
@@ -11,7 +11,7 @@
   pytest-asyncio,
   pytest-cov-stub,
 }:
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "x3dh";
   version = "1.3.0";
   pyproject = true;
@@ -19,12 +19,10 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "Syndace";
     repo = "python-x3dh";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-F2uUooi9N4Ib9cyDul4LXVtG99UYxhEGpZU427P1DFQ=";
   };
 
-  strictDeps = true;
-
   build-system = [
     setuptools
   ];
@@ -47,9 +45,9 @@ buildPythonPackage rec {
   meta = {
     description = "Python Implementation of the Extended Triple Diffie-Hellman key Agreement Protocol";
     homepage = "https://github.com/Syndace/python-x3dh";
-    changelog = "https://github.com/Syndace/python-x3dh/blob/v${version}/CHANGELOG.md";
+    changelog = "https://github.com/Syndace/python-x3dh/blob/v${finalAttrs.version}/CHANGELOG.md";
     license = lib.licenses.mit;
     teams = with lib.teams; [ ngi ];
     maintainers = [ ];
   };
-}
+})
