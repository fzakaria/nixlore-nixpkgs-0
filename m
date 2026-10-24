From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.autoflake: migrate to finalAttrs
Date: Sat, 24 Oct 2026 08:56:33 +0000
Message-ID: <578214.patch.0c77114ad5b6@nixpkgs.nixlore.dev>
In-Reply-To: <578214@nixpkgs.nixlore.dev>
References: <578214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578214/commits/0c77114ad5b65fa211d5a26f3cb9b8de3406541a
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/autoflake/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/autoflake/default.nix b/pkgs/development/python-modules/autoflake/default.nix
index 9f28908b4995..5379e2dda5dd 100644
--- a/pkgs/development/python-modules/autoflake/default.nix
+++ b/pkgs/development/python-modules/autoflake/default.nix
@@ -7,7 +7,7 @@
   pytestCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "autoflake";
   version = "2.4.0";
   pyproject = true;
@@ -15,7 +15,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "PyCQA";
     repo = "autoflake";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-Th2MyC6Yu+OLF7WZCG1e5VQqBIGz6Eaxx2dTaEpqTtA=";
   };
 
@@ -35,9 +35,9 @@ buildPythonPackage rec {
   meta = {
     description = "Tool to remove unused imports and unused variables";
     homepage = "https://github.com/PyCQA/autoflake";
-    changelog = "https://github.com/PyCQA/autoflake/releases/tag/v${version}";
+    changelog = "https://github.com/PyCQA/autoflake/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ yuriaisaka ];
     mainProgram = "autoflake";
   };
-}
+})
