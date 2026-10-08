From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 058/100] graphify: remove redundant __structuredAttrs, use finalAttrs
Date: Thu, 08 Oct 2026 20:47:18 +0000
Message-ID: <571869.patch.5ed3bb9cc24f@nixpkgs.nixlore.dev>
In-Reply-To: <571869@nixpkgs.nixlore.dev>
References: <571869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571869/commits/5ed3bb9cc24ff596c453961fec2b68246a87178c
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/graphify/package.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/gr/graphify/package.nix b/pkgs/by-name/gr/graphify/package.nix
index 3cd5ea217752..d2a1b193fba8 100644
--- a/pkgs/by-name/gr/graphify/package.nix
+++ b/pkgs/by-name/gr/graphify/package.nix
@@ -5,8 +5,7 @@
   python3,
 }:
 
-python3Packages.buildPythonApplication rec {
-  __structuredAttrs = true;
+python3Packages.buildPythonApplication (finalAttrs: {
   pname = "graphify";
   version = "0.9.74";
   pyproject = true;
@@ -14,7 +13,7 @@ python3Packages.buildPythonApplication rec {
   src = fetchFromGitHub {
     owner = "Graphify-Labs";
     repo = "graphify";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-AdQhEYKDHc9oaE9tr/YNx6EMM552gb9PlO3TvlKWgog=";
   };
 
@@ -130,7 +129,7 @@ python3Packages.buildPythonApplication rec {
   meta = {
     description = "AI coding assistant skill. Turn any folder of code, docs, papers, images, or videos into a queryable knowledge graph.";
     homepage = "https://github.com/Graphify-Labs/graphify";
-    changelog = "https://github.com/Graphify-Labs/graphify/blob/${src.tag}/CHANGELOG.md";
+    changelog = "https://github.com/Graphify-Labs/graphify/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     license = with lib.licenses; [
       asl20
       mit
@@ -138,4 +137,4 @@ python3Packages.buildPythonApplication rec {
     maintainers = with lib.maintainers; [ stunkymonkey ];
     mainProgram = "graphify";
   };
-}
+})
