From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.flowjax: 17.2.0 -> 17.2.1
Date: Tue, 06 Jan 2026 11:36:55 +0000
Message-ID: <477413.patch.36b6b32ed516@nixpkgs.nixlore.dev>
In-Reply-To: <477413@nixpkgs.nixlore.dev>
References: <477413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477413/commits/36b6b32ed516f091232f760498a9820b7d270b22
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/flowjax/default.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/flowjax/default.nix b/pkgs/development/python-modules/flowjax/default.nix
index 16f7473b783c..4dced1781ef9 100644
--- a/pkgs/development/python-modules/flowjax/default.nix
+++ b/pkgs/development/python-modules/flowjax/default.nix
@@ -21,16 +21,16 @@
   pytestCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "flowjax";
-  version = "17.2.0";
+  version = "17.2.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "danielward27";
     repo = "flowjax";
-    tag = "v${version}";
-    hash = "sha256-gaHlXm1M41njtgQt+f77Wd7q+PQ+1ipZiLtv59z1ma4=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-ghK3CxBlybajsvhjzjyDapUC71JwMz+njHn4hAztVUM=";
   };
 
   build-system = [
@@ -58,8 +58,8 @@ buildPythonPackage rec {
   meta = {
     description = "Distributions, bijections and normalizing flows using Equinox and JAX";
     homepage = "https://github.com/danielward27/flowjax";
-    changelog = "https://github.com/danielward27/flowjax/releases/tag/${src.tag}";
+    changelog = "https://github.com/danielward27/flowjax/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ GaetanLepage ];
   };
-}
+})
