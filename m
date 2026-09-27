From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] pgsrip: 0.1.12 -> 0.2.1; enable tests
Date: Sun, 27 Sep 2026 10:19:55 +0000
Message-ID: <567423.patch.0b365e3f8657@nixpkgs.nixlore.dev>
In-Reply-To: <567423@nixpkgs.nixlore.dev>
References: <567423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567423/commits/0b365e3f86575fe6b3d21cf4543898cd8df0c4f7
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog:
https://github.com/ratoaq2/pgsrip/blob/refs/tags/0.2.1/CHANGELOG.md
---
 pkgs/by-name/pg/pgsrip/package.nix | 48 +++++++++++++++++++++++-------
 1 file changed, 38 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/pg/pgsrip/package.nix b/pkgs/by-name/pg/pgsrip/package.nix
index 3f2545e0e026..72ef39f5de5d 100644
--- a/pkgs/by-name/pg/pgsrip/package.nix
+++ b/pkgs/by-name/pg/pgsrip/package.nix
@@ -6,24 +6,43 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "pgsrip";
-  version = "0.1.12";
+  version = "0.2.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ratoaq2";
     repo = "pgsrip";
     tag = finalAttrs.version;
-    hash = "sha256-8UzElhMdhjZERdogtAbkcfw67blk9lOTQ09vjF5SXm4=";
+    hash = "sha256-jFFPrjWacUSCgjheLblvwKhbTFOB4sHvN5tyAhSJxhY=";
   };
 
-  pythonRelaxDeps = [
-    "click"
-    "opencv-python"
-    "setuptools"
-    "trakit"
-  ];
+  # Before click 8.5.0 [1^], `ParamType` didn't have a `__class_getitem__` [2^],
+  # so `click.ParamType[Language, str]` would not be considered as a type hint
+  # and click fails at runtime with: `TypeError: type 'ParamType' is not subscriptable`.
+  #
+  # At the time of writing, click in Nixpkgs is at version 8.3.3, although
+  # there is an open PR to update it [3^].
+  #
+  # The easiest fix for now is to just disable these type hints until click is
+  # updated.
+  #
+  # [1^]: https://github.com/pallets/click/pull/3407
+  # [2^]: https://docs.python.org/3/reference/datamodel.html#the-purpose-of-class-getitem
+  # [3^]: https://github.com/NixOS/nixpkgs/pull/544890
+  postPatch = lib.optionalString (lib.versionOlder python3Packages.click.version "8.5.0") ''
+    substituteInPlace pgsrip/cli.py \
+      --replace-fail \
+        "click.ParamType[Language, str]" \
+        "click.ParamType" \
+      --replace-fail \
+        "click.ParamType[timedelta, str]" \
+        "click.ParamType" \
+      --replace-fail \
+        "click.ParamType[frozenset[int], str]" \
+        "click.ParamType"
+  '';
 
-  build-system = with python3Packages; [ poetry-core ];
+  build-system = with python3Packages; [ hatchling ];
 
   dependencies = with python3Packages; [
     babelfish
@@ -37,12 +56,21 @@ python3Packages.buildPythonApplication (finalAttrs: {
     trakit
   ];
 
+  nativeCheckInputs = with python3Packages; [
+    pytestCheckHook
+  ];
+
+  disabledTests = [
+    # fails to find the `git` dir, which is removed by the fetcher
+    "test_repository_knowledge_is_consistent"
+  ];
+
   pythonImportsCheck = [ "pgsrip" ];
 
   meta = {
     description = "Rip your PGS subtitles";
     homepage = "https://github.com/ratoaq2/pgsrip";
-    changelog = "https://github.com/ratoaq2/pgsrip/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    changelog = "https://github.com/ratoaq2/pgsrip/blob/${finalAttrs.src.rev}/CHANGELOG.md";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ eljamm ];
     mainProgram = "pgsrip";
