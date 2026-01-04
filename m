From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 36/69] python3Packages.oddsprout: use finalAttrs
Date: Sun, 04 Jan 2026 23:18:15 +0000
Message-ID: <476981.patch.8ae951113592@nixpkgs.nixlore.dev>
In-Reply-To: <476981@nixpkgs.nixlore.dev>
References: <476981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476981/commits/8ae951113592a89a05e17da2b69173c7cd9a5e78
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/oddsprout/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/oddsprout/default.nix b/pkgs/development/python-modules/oddsprout/default.nix
index 3c02f24b6338..708d80780fb5 100644
--- a/pkgs/development/python-modules/oddsprout/default.nix
+++ b/pkgs/development/python-modules/oddsprout/default.nix
@@ -9,7 +9,7 @@
   ixia,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "oddsprout";
   version = "0.1.2";
   pyproject = true;
@@ -19,7 +19,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "trag1c";
     repo = "oddsprout";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-RfAU3/Je3aC8JjQ51DqRCSAIfW2tQmQPP6G0/bfa1ZE=";
   };
 
@@ -35,7 +35,7 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "oddsprout" ];
 
   meta = {
-    changelog = "https://github.com/trag1c/oddsprout/blob/${src.rev}/CHANGELOG.md";
+    changelog = "https://github.com/trag1c/oddsprout/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     description = "Generate random JSON with no schemas involved";
     license = lib.licenses.mit;
     homepage = "https://trag1c.github.io/oddsprout";
@@ -45,4 +45,4 @@ buildPythonPackage rec {
     ];
     mainProgram = "oddsprout";
   };
-}
+})
