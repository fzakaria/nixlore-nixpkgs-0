From: "Hugo Herter" <git@hugoherter.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python: tyro: 0.9.35 -> 1.0.2
Date: Fri, 19 Dec 2025 13:12:39 +0000
Message-ID: <472377.patch.a5fa9da8ae71@nixpkgs.nixlore.dev>
In-Reply-To: <472377@nixpkgs.nixlore.dev>
References: <472377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472377/commits/a5fa9da8ae712a5ba7dee5fb30b19e39b87191db
X-GitHub-Login: hoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit was automatically generated using update-python-libraries.
---
 pkgs/development/python-modules/tyro/default.nix | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tyro/default.nix b/pkgs/development/python-modules/tyro/default.nix
index cc9a2665cd74..04ced60e271e 100644
--- a/pkgs/development/python-modules/tyro/default.nix
+++ b/pkgs/development/python-modules/tyro/default.nix
@@ -23,18 +23,20 @@
   pydantic,
   pytestCheckHook,
   torch,
+  universal-pathlib,
+  bashInteractive,
 }:
 
 buildPythonPackage rec {
   pname = "tyro";
-  version = "0.9.35";
+  version = "1.0.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "brentyi";
     repo = "tyro";
     tag = "v${version}";
-    hash = "sha256-W1AtdZslaQ+lBR8vTmiq+MprDjqXc8fSWZ/63mS2obY=";
+    hash = "sha256-7Y42fq0xeuKr3+jBiFZEFEpe39sz7yMYVT8C1o9i6tE=";
   };
 
   build-system = [ hatchling ];
@@ -57,8 +59,15 @@ buildPythonPackage rec {
     pydantic
     pytestCheckHook
     torch
+    universal-pathlib
+    bashInteractive
   ];
 
+  preCheck = ''
+    export COLUMNS=200
+    export LINES=200
+  '';
+
   pythonImportsCheck = [ "tyro" ];
 
   meta = {
