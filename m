From: "Nicholas Gigliotti" <ndgigliotti@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.shopify-spy: 0.4.1 -> 0.5.0
Date: Thu, 26 Nov 2026 02:15:13 +0000
Message-ID: <593397.patch.0db5a34a05d4@nixpkgs.nixlore.dev>
In-Reply-To: <593397@nixpkgs.nixlore.dev>
References: <593397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593397/commits/0db5a34a05d4a5e4ea4d0d52ec0de8fd368cf9c4
X-GitHub-Login: ndgigliotti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/ndgigliotti/shopify-spy/blob/v0.5.0/CHANGELOG.md
Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/development/python-modules/shopify-spy/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/shopify-spy/default.nix b/pkgs/development/python-modules/shopify-spy/default.nix
index 9cfbf8132dd8..df237365b6db 100644
--- a/pkgs/development/python-modules/shopify-spy/default.nix
+++ b/pkgs/development/python-modules/shopify-spy/default.nix
@@ -29,14 +29,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "shopify-spy";
-  version = "0.4.1";
+  version = "0.5.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ndgigliotti";
     repo = "shopify-spy";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-oPcL7zni9vi9cPJgBvlT6I9Ve0KmlUJdCuHsdskmR5c=";
+    hash = "sha256-SKdaibFihgTkUmdO7p3i+m3eqZpBbPwcL3yvnljdhJQ=";
   };
 
   build-system = [ hatchling ];
@@ -50,7 +50,8 @@ buildPythonPackage (finalAttrs: {
     pyyaml
     rich
     typer
-  ];
+  ]
+  ++ httpx.optional-dependencies.socks;
 
   optional-dependencies = {
     excel = [ xlsxwriter ];
