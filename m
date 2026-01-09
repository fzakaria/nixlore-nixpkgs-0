From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.kantoku: apply finalAttrs fix
Date: Fri, 09 Jan 2026 01:36:24 +0000
Message-ID: <478255.patch.01e0d8e2e3f7@nixpkgs.nixlore.dev>
In-Reply-To: <478255@nixpkgs.nixlore.dev>
References: <478255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478255/commits/01e0d8e2e3f72f572315dfc7a09f48a7f3975a05
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/kantoku/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/kantoku/default.nix b/pkgs/development/python-modules/kantoku/default.nix
index 4ec5726a2341..97f16e9385ed 100644
--- a/pkgs/development/python-modules/kantoku/default.nix
+++ b/pkgs/development/python-modules/kantoku/default.nix
@@ -14,7 +14,7 @@
   tornado,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "kantoku";
   version = "0.18.3";
   pyproject = true;
@@ -22,7 +22,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "bentoml";
     repo = "kantoku";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-pI79B7TDZwL4Jz5e7PDPIf8iIGiwCOKFI2jReUt8UNg=";
   };
 
@@ -59,8 +59,8 @@ buildPythonPackage rec {
   meta = {
     description = "A Process & Socket Manager built with zmq";
     homepage = "https://github.com/bentoml/kantoku";
-    changelog = "https://github.com/bentoml/kantoku/releases/tag/${version}";
+    changelog = "https://github.com/bentoml/kantoku/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ fab ];
   };
-}
+})
