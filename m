From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/68] base16-shell-preview: refactor
Date: Fri, 06 Feb 2026 21:29:37 +0000
Message-ID: <487760.patch.4ec5ba2a9088@nixpkgs.nixlore.dev>
In-Reply-To: <487760@nixpkgs.nixlore.dev>
References: <487760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487760/commits/4ec5ba2a9088a33e6dcb24a7b9962f48764410b4
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/by-name/ba/base16-shell-preview/package.nix | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ba/base16-shell-preview/package.nix b/pkgs/by-name/ba/base16-shell-preview/package.nix
index d31452023906..96155499eaa4 100644
--- a/pkgs/by-name/ba/base16-shell-preview/package.nix
+++ b/pkgs/by-name/ba/base16-shell-preview/package.nix
@@ -4,17 +4,14 @@
   fetchPypi,
 }:
 
-let
+python3Packages.buildPythonApplication (finalAttrs: {
   pname = "base16-shell-preview";
   version = "1.1.0";
-in
-python3Packages.buildPythonApplication {
-  inherit pname version;
   pyproject = true;
 
   src = fetchPypi {
-    inherit version;
-    pname = "${lib.replaceStrings [ "-" ] [ "_" ] pname}";
+    inherit (finalAttrs) version;
+    pname = "${lib.replaceStrings [ "-" ] [ "_" ] finalAttrs.pname}";
     hash = "sha256-UWS1weiccSGqBU8grPAUKkuXb7qs5wliHVaPgdW4KtI=";
   };
 
@@ -33,4 +30,4 @@ python3Packages.buildPythonApplication {
     license = lib.licenses.mit;
     maintainers = [ ];
   };
-}
+})
