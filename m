From: "Nicholas Gigliotti" <ndgigliotti@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.shopify-spy: 0.5.0 -> 0.5.1
Date: Fri, 27 Nov 2026 19:34:32 +0000
Message-ID: <594316.patch.be65e5150a06@nixpkgs.nixlore.dev>
In-Reply-To: <594316@nixpkgs.nixlore.dev>
References: <594316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594316/commits/be65e5150a066d7fc1b31404fe8a93cc77622e71
X-GitHub-Login: ndgigliotti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/ndgigliotti/shopify-spy/blob/v0.5.1/CHANGELOG.md
Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/development/python-modules/shopify-spy/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/shopify-spy/default.nix b/pkgs/development/python-modules/shopify-spy/default.nix
index df237365b6db..f7e63c57d92c 100644
--- a/pkgs/development/python-modules/shopify-spy/default.nix
+++ b/pkgs/development/python-modules/shopify-spy/default.nix
@@ -29,14 +29,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "shopify-spy";
-  version = "0.5.0";
+  version = "0.5.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ndgigliotti";
     repo = "shopify-spy";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-SKdaibFihgTkUmdO7p3i+m3eqZpBbPwcL3yvnljdhJQ=";
+    hash = "sha256-P7ktj/I9C4OjnIzeHfK/z+/jkbgz88AG9G03qzobk2w=";
   };
 
   build-system = [ hatchling ];
@@ -73,6 +73,9 @@ buildPythonPackage (finalAttrs: {
     "e2e"
   ];
 
+  # Tests that start a local HTTP server fail in the Darwin sandbox without this
+  __darwinAllowLocalNetworking = true;
+
   pythonImportsCheck = [ "shopify_spy" ];
 
   meta = {
