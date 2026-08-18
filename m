From: "Stefan Haan" <stefan@kikeriki.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.jupyter-client: 8.8.0 -> 8.9.1
Date: Tue, 18 Aug 2026 13:36:58 +0000
Message-ID: <553922.patch.d3153adbd452@nixpkgs.nixlore.dev>
In-Reply-To: <553922@nixpkgs.nixlore.dev>
References: <553922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553922/commits/d3153adbd452eeb811268a3fe594c57d6554829c
X-GitHub-Login: haansn08
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/jupyter-client/default.nix     | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/jupyter-client/default.nix b/pkgs/development/python-modules/jupyter-client/default.nix
index e584fbb3f7a1..e6cd0295f48a 100644
--- a/pkgs/development/python-modules/jupyter-client/default.nix
+++ b/pkgs/development/python-modules/jupyter-client/default.nix
@@ -8,17 +8,19 @@
   pyzmq,
   tornado,
   traitlets,
+  typing-extensions,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "jupyter-client";
-  version = "8.8.0";
+  version = "8.9.1";
   pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchPypi {
     pname = "jupyter_client";
-    inherit version;
-    hash = "sha256-1VaBFBmk8tlshprzToVOPwWbfMLW0Bqc2chcJnaRvj4=";
+    inherit (finalAttrs) version;
+    hash = "sha256-pY9zDdnnKLoWuh1i68z3/+Hrvbzk6Vz66UG3Mhrh9Po=";
   };
 
   build-system = [ hatchling ];
@@ -29,6 +31,7 @@ buildPythonPackage rec {
     pyzmq
     tornado
     traitlets
+    typing-extensions
   ];
 
   pythonImportsCheck = [ "jupyter_client" ];
@@ -39,8 +42,8 @@ buildPythonPackage rec {
   meta = {
     description = "Jupyter protocol implementation and client libraries";
     homepage = "https://github.com/jupyter/jupyter_client";
-    changelog = "https://github.com/jupyter/jupyter_client/blob/v${version}/CHANGELOG.md";
+    changelog = "https://github.com/jupyter/jupyter_client/blob/v${finalAttrs.version}/CHANGELOG.md";
     license = lib.licenses.bsd3;
     teams = [ lib.teams.jupyter ];
   };
-}
+})
