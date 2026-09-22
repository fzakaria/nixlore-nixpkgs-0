From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] modal: install agent skills
Date: Tue, 22 Sep 2026 19:46:59 +0000
Message-ID: <565988.patch.7b8efda46972@nixpkgs.nixlore.dev>
In-Reply-To: <565988@nixpkgs.nixlore.dev>
References: <565988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565988/commits/7b8efda46972271c8c953f745072b5e25a505ed6
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Work sponsored by exa.ai.

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/development/python-modules/modal/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/modal/default.nix b/pkgs/development/python-modules/modal/default.nix
index 9a0ecd7c3562..e2d7fe04538a 100644
--- a/pkgs/development/python-modules/modal/default.nix
+++ b/pkgs/development/python-modules/modal/default.nix
@@ -11,6 +11,7 @@
   grpcio-tools,
   grpclib,
   httpx,
+  installAgentSkills,
   invoke,
   ipython,
   mypy,
@@ -64,6 +65,7 @@ buildPythonPackage (finalAttrs: {
   ];
 
   nativeBuildInputs = [
+    installAgentSkills
     invoke
     ipython
     grpcio-tools
@@ -111,6 +113,10 @@ buildPythonPackage (finalAttrs: {
     versionCheckHook
   ];
 
+  preInstall = ''
+    rm -rf build/lib/modal/skills
+  '';
+
   disabledTestPaths = [
     # Fail due to not finding /bin/bash
     "test/app_composition_test.py"
