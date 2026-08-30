From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] poetryPlugins.poeblix: modernize
Date: Sun, 30 Aug 2026 05:22:32 +0000
Message-ID: <557910.patch.efd5542fbfdf@nixpkgs.nixlore.dev>
In-Reply-To: <557910@nixpkgs.nixlore.dev>
References: <557910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557910/commits/efd5542fbfdf1e65ef132ec56aa0793d8c6098eb
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/poetry/plugins/poeblix.nix | 23 +++++++++++++---------
 1 file changed, 14 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/po/poetry/plugins/poeblix.nix b/pkgs/by-name/po/poetry/plugins/poeblix.nix
index 02a54631f7e6..5a7eeb33ac5d 100644
--- a/pkgs/by-name/po/poetry/plugins/poeblix.nix
+++ b/pkgs/by-name/po/poetry/plugins/poeblix.nix
@@ -2,10 +2,11 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  poetry,
   poetry-core,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "poeblix";
   version = "0.10.0";
   pyproject = true;
@@ -13,26 +14,30 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "spoorn";
     repo = "poeblix";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-TKadEOk9kM3ZYsQmE2ftzjHNGNKI17p0biMr+Nskigs=";
   };
 
-  postPatch = ''
-    sed -i '/poetry =/d' pyproject.toml
-  '';
-
-  nativeBuildInputs = [
+  build-system = [
     poetry-core
   ];
 
+  pythonRelaxDeps = [
+    "poetry"
+  ];
+
+  buildInputs = [
+    poetry
+  ];
+
   doCheck = false;
   pythonImportsCheck = [ "poeblix" ];
 
   meta = {
-    changelog = "https://github.com/spoorn/poeblix/releases/tag/${lib.removePrefix "refs/tags/" src.rev}";
+    changelog = "https://github.com/spoorn/poeblix/releases/tag/${finalAttrs.src.tag}";
     description = "Poetry Plugin that adds various features that extend the poetry command such as building wheel files with locked dependencies, and validations of wheel/docker containers";
     license = lib.licenses.mit;
     homepage = "https://github.com/spoorn/poeblix";
     maintainers = with lib.maintainers; [ hennk ];
   };
-}
+})
