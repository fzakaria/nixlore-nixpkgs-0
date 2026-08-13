From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git-privacy: patch Python 3.14 incompatibility
Date: Thu, 13 Aug 2026 09:51:30 +0000
Message-ID: <552228.patch.0057ba7cf74d@nixpkgs.nixlore.dev>
In-Reply-To: <552228@nixpkgs.nixlore.dev>
References: <552228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552228/commits/0057ba7cf74db8833fd93cb5770f2ab5179a419b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git-privacy/package.nix | 26 ++++++++++++++++---------
 1 file changed, 17 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/gi/git-privacy/package.nix b/pkgs/by-name/gi/git-privacy/package.nix
index ecd8ed84e55c..d7f5f90265bd 100644
--- a/pkgs/by-name/gi/git-privacy/package.nix
+++ b/pkgs/by-name/gi/git-privacy/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   fetchFromGitHub,
-  git,
+  gitMinimal,
   python3,
 }:
 
@@ -13,25 +13,34 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
   src = fetchFromGitHub {
     owner = "EMPRI-DEVOPS";
     repo = "git-privacy";
-    rev = "v${finalAttrs.version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-b2RkRL8/mZwqc3xCs+oltzualhQtp/7F9POlLlT3UUU=";
   };
 
-  build-system = with python3.pkgs; [
-    setuptools
-  ];
+  build-system = with python3.pkgs; [ setuptools ];
+
+  postPatch = ''
+    # https://github.com/EMPRI-DEVOPS/git-privacy/issues/52
+    substituteInPlace gitprivacy/gitprivacy.py \
+      --replace "from pkg_resources import resource_stream, resource_string" "from importlib import resources" \
+      --replace "hook_txt = resource_string('gitprivacy.resources.hooks', hook).decode()" "hook_txt = resources.files('gitprivacy.resources.hooks').joinpath(hook).read_text()" \
+      --replace "with resource_stream('gitprivacy.resources.hooks', hook) as src, dst:" "with resources.files('gitprivacy.resources.hooks').joinpath(hook).open('rb') as src, dst:"
+  '';
 
   dependencies = with python3.pkgs; [
     click
     git-filter-repo
     gitpython
+    packaging
     pynacl
     setuptools
   ];
 
   nativeCheckInputs = with python3.pkgs; [
-    git
+    gitMinimal
+    packaging
     pytestCheckHook
+    setuptools
   ];
 
   disabledTests = [
@@ -39,13 +48,12 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     "TestGitPrivacy"
   ];
 
-  pythonImportsCheck = [
-    "gitprivacy"
-  ];
+  pythonImportsCheck = [ "gitprivacy" ];
 
   meta = {
     description = "Tool to redact Git author and committer dates";
     homepage = "https://github.com/EMPRI-DEVOPS/git-privacy";
+    changelog = "https://github.com/EMPRI-DEVOPS/git-privacy/releases/tag/${finalAttrs.src.rev}";
     license = lib.licenses.bsd2;
     maintainers = with lib.maintainers; [ fab ];
     mainProgram = "git-privacy";
