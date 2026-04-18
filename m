From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.jupyterlab-server: use finalAttrs
Date: Sat, 18 Apr 2026 07:40:11 +0000
Message-ID: <511097.patch.a6fc5809f127@nixpkgs.nixlore.dev>
In-Reply-To: <511097@nixpkgs.nixlore.dev>
References: <511097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511097/commits/a6fc5809f127a6788f340130f8d3560667b89c62
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/jupyterlab-server/default.nix       | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/jupyterlab-server/default.nix b/pkgs/development/python-modules/jupyterlab-server/default.nix
index a87b821b54aa..986b9e236e68 100644
--- a/pkgs/development/python-modules/jupyterlab-server/default.nix
+++ b/pkgs/development/python-modules/jupyterlab-server/default.nix
@@ -18,14 +18,14 @@
   strict-rfc3339,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "jupyterlab-server";
   version = "2.28.0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "jupyterlab_server";
-    inherit version;
+    inherit (finalAttrs) version;
     hash = "sha256-NbqoGJixX5NXPi3spQ0RrArkB+u2iCmdOlITJlAzcSw=";
   };
 
@@ -58,7 +58,7 @@ buildPythonPackage rec {
     requests-mock
     strict-rfc3339
   ]
-  ++ optional-dependencies.openapi;
+  ++ finalAttrs.passthru.optional-dependencies.openapi;
 
   preCheck = ''
     export HOME=$(mktemp -d)
@@ -82,8 +82,8 @@ buildPythonPackage rec {
   meta = {
     description = "Set of server components for JupyterLab and JupyterLab like applications";
     homepage = "https://github.com/jupyterlab/jupyterlab_server";
-    changelog = "https://github.com/jupyterlab/jupyterlab_server/blob/v${version}/CHANGELOG.md";
+    changelog = "https://github.com/jupyterlab/jupyterlab_server/blob/v${finalAttrs.version}/CHANGELOG.md";
     license = lib.licenses.bsd3;
     teams = [ lib.teams.jupyter ];
   };
-}
+})
