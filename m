From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] audiness: 0.5.0 -> 1.0.0
Date: Thu, 09 Apr 2026 09:40:18 +0000
Message-ID: <508264.patch.be70f1f7f91f@nixpkgs.nixlore.dev>
In-Reply-To: <508264@nixpkgs.nixlore.dev>
References: <508264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508264/commits/be70f1f7f91f8edbdee0f81e6f8bf01dbcbf75ba
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/audiusGmbH/audiness/compare/0.5.0...1.0.0

Changelog: https://github.com/audius/audiness/releases/tag/1.0.0
---
 pkgs/by-name/au/audiness/package.nix | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/au/audiness/package.nix b/pkgs/by-name/au/audiness/package.nix
index f6b3aba177a6..868497ae9e04 100644
--- a/pkgs/by-name/au/audiness/package.nix
+++ b/pkgs/by-name/au/audiness/package.nix
@@ -6,14 +6,14 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "audiness";
-  version = "0.5.0";
+  version = "1.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "audiusGmbH";
     repo = "audiness";
     tag = finalAttrs.version;
-    hash = "sha256-+5NDea4p/JWEk305EhAtab3to36a74KR50eosw6c5qI=";
+    hash = "sha256-row372NA8/DJbI6WJyGmKrlfuCsxUa5inhMljRzShT8=";
   };
 
   pythonRelaxDeps = [
@@ -29,12 +29,17 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     validators
   ];
 
+  nativeCheckInputs = with python3.pkgs; [
+    pytest-mock
+    pytestCheckHook
+  ];
+
   pythonImportsCheck = [ "audiness" ];
 
   meta = {
     description = "CLI tool to interact with Nessus";
-    homepage = "https://github.com/audiusGmbH/audiness";
-    changelog = "https://github.com/audiusGmbH/audiness/releases/tag/${finalAttrs.version}";
+    homepage = "https://github.com/audius/audiness";
+    changelog = "https://github.com/audius/audiness/releases/tag/${finalAttrs.version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
     mainProgram = "audiness";
