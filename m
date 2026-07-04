From: "Yaroslav Bolyukin" <iam@lach.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.xarray: 2026.04.0 -> unstable-2026-07-03
Date: Sat, 04 Jul 2026 16:04:28 +0000
Message-ID: <538425.patch.a626a9e73318@nixpkgs.nixlore.dev>
In-Reply-To: <538425@nixpkgs.nixlore.dev>
References: <538425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538425/commits/a626a9e733185c036fbe228d0358be61ed333eb2
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/xarray/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/xarray/default.nix b/pkgs/development/python-modules/xarray/default.nix
index b0e9e537cd56..bab4f5725fa0 100644
--- a/pkgs/development/python-modules/xarray/default.nix
+++ b/pkgs/development/python-modules/xarray/default.nix
@@ -39,7 +39,9 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "xarray";
-  version = "2026.04.0";
+  # 2026.04.0 is broken with numpy 2.5, no tagged release yet.
+  version = "unstable-2026-07-03";
+  env.SETUPTOOLS_SCM_PRETEND_VERSION = "2026.04.0";
   pyproject = true;
   # Needed mainly for pytestFlags with spaces
   __structuredAttrs = true;
@@ -47,8 +49,8 @@ buildPythonPackage (finalAttrs: {
   src = fetchFromGitHub {
     owner = "pydata";
     repo = "xarray";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-BsgL+Xo9fTMLLdz5AfScnKGuBa76cE85LuUzB4ZNLiY=";
+    rev = "030c9298839a6b69b5d7a76817c49699a4209e8f";
+    hash = "sha256-0F53lNbiwzZZqLdgN3itzhF7urOSRj78K8rKsWewM2k=";
   };
 
   postPatch = ''
@@ -129,7 +131,7 @@ buildPythonPackage (finalAttrs: {
   pythonImportsCheck = [ "xarray" ];
 
   meta = {
-    changelog = "https://github.com/pydata/xarray/blob/${finalAttrs.src.tag}/doc/whats-new.rst";
+    changelog = "https://github.com/pydata/xarray/blob/${finalAttrs.src.rev}/doc/whats-new.rst";
     description = "N-D labeled arrays and datasets in Python";
     homepage = "https://github.com/pydata/xarray";
     license = lib.licenses.asl20;
