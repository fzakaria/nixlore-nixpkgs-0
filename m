From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.logurich: 0.9.3 -> 1.0.1
Date: Tue, 17 Nov 2026 09:27:19 +0000
Message-ID: <589420.patch.35892c2ceef2@nixpkgs.nixlore.dev>
In-Reply-To: <589420@nixpkgs.nixlore.dev>
References: <589420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589420/commits/35892c2ceef234064db3bf19f55b65c40f4ca87d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/PakitoSec/logurich/releases/tag/v1.0.1
---
 pkgs/development/python-modules/logurich/default.nix | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/logurich/default.nix b/pkgs/development/python-modules/logurich/default.nix
index 8049d1d52516..5b83e2b03746 100644
--- a/pkgs/development/python-modules/logurich/default.nix
+++ b/pkgs/development/python-modules/logurich/default.nix
@@ -11,19 +11,19 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "logurich";
-  version = "0.9.3";
+  version = "1.0.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "PakitoSec";
     repo = "logurich";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-VYlmwDws8YjjcWGugD/CMqCoutKQj0W7J8NHkMzsX8U=";
+    hash = "sha256-WkbE1bUWQWd/Zb9Nkv0HMNp9FK6QRceWmdm0zplD9HU=";
   };
 
   postPatch = ''
     substituteInPlace pyproject.toml \
-      --replace-fail "uv_build>=0.9.20,<0.10.0" "uv_build"
+      --replace-fail "uv_build>=0.12.1,<0.13.0" "uv_build"
   '';
 
   pythonRelaxDeps = [ "rich" ];
@@ -36,9 +36,7 @@ buildPythonPackage (finalAttrs: {
   ];
 
   optional-dependencies = {
-    click = [
-      click
-    ];
+    click = [ click ];
   };
 
   nativeCheckInputs = [ pytestCheckHook ];
