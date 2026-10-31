From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.pytest-recording: use finalAttrs
Date: Sat, 31 Oct 2026 17:27:13 +0000
Message-ID: <581474.patch.2492f5efc6aa@nixpkgs.nixlore.dev>
In-Reply-To: <581474@nixpkgs.nixlore.dev>
References: <581474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581474/commits/2492f5efc6aa15a914e44da13bdf65261acf2711
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pytest-recording/default.nix           | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pytest-recording/default.nix b/pkgs/development/python-modules/pytest-recording/default.nix
index 114485ec6c4f..b9ab5d34eb55 100644
--- a/pkgs/development/python-modules/pytest-recording/default.nix
+++ b/pkgs/development/python-modules/pytest-recording/default.nix
@@ -14,7 +14,7 @@
   requests,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "pytest-recording";
   version = "0.14.0";
   pyproject = true;
@@ -22,7 +22,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "kiwicom";
     repo = "pytest-recording";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-C2eiuOIxXjwcxk57JepFItym9OqZtwpTOog4CiX7PnE=";
   };
 
@@ -56,10 +56,10 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "pytest_recording" ];
 
   meta = {
-    changelog = "https://github.com/kiwicom/pytest-recording/blob/${src.tag}/docs/changelog.rst";
+    changelog = "https://github.com/kiwicom/pytest-recording/blob/${finalAttrs.src.tag}/docs/changelog.rst";
     description = "Pytest plugin that allows you recording of network interactions via VCR.py";
     homepage = "https://github.com/kiwicom/pytest-recording";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ jbgosselin ];
   };
-}
+})
