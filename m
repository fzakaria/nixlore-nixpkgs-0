From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.prefect: 3.8.6 -> 3.9.0
Date: Sun, 25 Oct 2026 08:57:13 +0000
Message-ID: <578690.patch.fe631a2b61bc@nixpkgs.nixlore.dev>
In-Reply-To: <578690@nixpkgs.nixlore.dev>
References: <578690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578690/commits/fe631a2b61bc3dcb110f5e92aa153c23afb01377
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/PrefectHQ/prefect/releases/tag/3.9.0
---
 pkgs/development/python-modules/prefect/default.nix | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/prefect/default.nix b/pkgs/development/python-modules/prefect/default.nix
index 026df0ed5b2e..458baab4ad29 100644
--- a/pkgs/development/python-modules/prefect/default.nix
+++ b/pkgs/development/python-modules/prefect/default.nix
@@ -92,17 +92,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "prefect";
-  version = "3.8.6";
+  version = "3.9.0";
   pyproject = true;
 
-  # keeps list elements containing spaces intact, which disabledTests below needs
-  __structuredAttrs = true;
-
   src = fetchFromGitHub {
     owner = "PrefectHQ";
     repo = "prefect";
     tag = finalAttrs.version;
-    hash = "sha256-B9JWnAVZCGZADoO6TdgCpCVmFqDBeXpc6FFb1NzcA5E=";
+    hash = "sha256-RVcUkRauNZW3zU5SA1SMVGMYDyLTv2r8PuQeP5wvDDg=";
   };
 
   postPatch = ''
@@ -118,6 +115,12 @@ buildPythonPackage (finalAttrs: {
         '__development_base_path__: pathlib.Path = pathlib.Path("${finalAttrs.src}")'
   '';
 
+  pythonRelaxDeps = [
+    "certifi"
+    "python-slugify"
+    "websockets"
+  ];
+
   nativeBuildInputs = [
     # versioningit: NotVCSError: Git not installed; assuming this isn't a Git repository
     (writeShellScriptBin "git" "false")
