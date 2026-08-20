From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.markdown-inline-graphviz-extension: use `finalAttrs` pattern
Date: Thu, 20 Aug 2026 13:00:51 +0000
Message-ID: <554694.patch.686ab6acee7c@nixpkgs.nixlore.dev>
In-Reply-To: <554694@nixpkgs.nixlore.dev>
References: <554694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554694/commits/686ab6acee7c651ff8be41890ec2aadf84c456c8
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../markdown-inline-graphviz-extension/default.nix        | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/markdown-inline-graphviz-extension/default.nix b/pkgs/development/python-modules/markdown-inline-graphviz-extension/default.nix
index 4b27fd39df80..0cd1181cf035 100644
--- a/pkgs/development/python-modules/markdown-inline-graphviz-extension/default.nix
+++ b/pkgs/development/python-modules/markdown-inline-graphviz-extension/default.nix
@@ -8,7 +8,7 @@
   markdown,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "markdown-inline-graphviz-extension";
   version = "1.1.3";
   pyproject = true;
@@ -16,7 +16,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "cesaremorel";
     repo = "markdown-inline-graphviz";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-FUBRFImX5NOxyYAK7z5Bo8VKVQllTbEewEGZXtVMBQE=";
   };
 
@@ -47,8 +47,8 @@ buildPythonPackage rec {
   meta = {
     description = "Render inline graphs with Markdown and Graphviz";
     homepage = "https://github.com/cesaremorel/markdown-inline-graphviz/";
-    changelog = "https://github.com/cesaremorel/markdown-inline-graphviz/releases/tag/${src.tag}";
+    changelog = "https://github.com/cesaremorel/markdown-inline-graphviz/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = [ ];
   };
-}
+})
