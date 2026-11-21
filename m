From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pq-cli: 1.0.4 -> 1.1.0
Date: Sat, 21 Nov 2026 08:30:06 +0000
Message-ID: <591205.patch.0a310ab50620@nixpkgs.nixlore.dev>
In-Reply-To: <591205@nixpkgs.nixlore.dev>
References: <591205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591205/commits/0a310ab5062070f6476d283515a88e6307600952
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/pq/pq-cli/package.nix | 19 ++++++++-----------
 1 file changed, 8 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/pq/pq-cli/package.nix b/pkgs/by-name/pq/pq-cli/package.nix
index df173f7d1684..846e240d6578 100644
--- a/pkgs/by-name/pq/pq-cli/package.nix
+++ b/pkgs/by-name/pq/pq-cli/package.nix
@@ -2,29 +2,24 @@
   lib,
   fetchFromGitHub,
   python3Packages,
-  unstableGitUpdater,
+  nix-update-script,
 }:
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "pq-cli";
-  version = "1.0.4";
+  version = "1.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "rr-";
     repo = "pq-cli";
     tag = finalAttrs.version;
-    hash = "sha256-QpHNN+rZwhZ45kY4/Czm0iJp/n6yx4ukcjSjpco5yKE=";
+    hash = "sha256-6yqPhvqAlZVe1++YgKQA5CkCKKHbkbVNySyzyo1XBT4=";
   };
 
-  build-system = with python3Packages; [
-    hatchling
-    setuptools
-    poetry-core
-  ];
+  build-system = with python3Packages; [ hatchling ];
 
   dependencies = with python3Packages; [
-    xdg
     xdg-base-dirs
     urwid
     urwid-readline
@@ -35,12 +30,14 @@ python3Packages.buildPythonApplication (finalAttrs: {
     "urwid-readline"
   ];
 
-  passthru.updateScript = unstableGitUpdater { };
+  nativeCheckInputs = with python3Packages; [ pytestCheckHook ];
+
+  passthru.updateScript = nix-update-script { };
 
   meta = {
     description = "Progress Quest: the CLI edition";
     homepage = "https://github.com/rr-/pq-cli";
-    changelog = "https://github.com/rr-/pq-cli/releases/tag/${finalAttrs.src.tag}";
+    changelog = "https://github.com/rr-/pq-cli/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ genga898 ];
     mainProgram = "pqcli";
