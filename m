From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] neothesia: enable structuredAttrs
Date: Mon, 02 Nov 2026 23:44:38 +0000
Message-ID: <582470.patch.35a3ca089977@nixpkgs.nixlore.dev>
In-Reply-To: <582470@nixpkgs.nixlore.dev>
References: <582470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582470/commits/35a3ca0899779b4e554de23f6750581e3e9f075e
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/neothesia/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ne/neothesia/package.nix b/pkgs/by-name/ne/neothesia/package.nix
index 9aa6d9eb1dde..394ca39ba4a2 100644
--- a/pkgs/by-name/ne/neothesia/package.nix
+++ b/pkgs/by-name/ne/neothesia/package.nix
@@ -19,6 +19,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   pname = "neothesia";
   version = "0.4.0";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "PolyMeilex";
     repo = "Neothesia";
@@ -47,7 +49,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   cargoHash = "sha256-gX9DlgPgrM8KukX3auxbBKpJq7QG4+kRhHSUk3eQjAQ=";
 
   cargoBuildFlags = [
-    "-p neothesia -p neothesia-cli"
+    "--package=neothesia"
+    "--package=neothesia-cli"
   ];
 
   postInstall = ''
