From: "BatteredBunny" <ayes2022@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.exllamav3: 0.0.26 -> 0.0.38
Date: Mon, 01 Jun 2026 09:22:02 +0000
Message-ID: <526672.patch.bf4e849c842e@nixpkgs.nixlore.dev>
In-Reply-To: <526672@nixpkgs.nixlore.dev>
References: <526672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526672/commits/bf4e849c842e5511e561a88000d48c21d6b384c3
X-GitHub-Login: BatteredBunny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ac3f75b1bb68b9320680ae512243eb96aa4ba028)
---
 pkgs/development/python-modules/exllamav3/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/exllamav3/default.nix b/pkgs/development/python-modules/exllamav3/default.nix
index d7f2b13eb33f..c734222c2421 100644
--- a/pkgs/development/python-modules/exllamav3/default.nix
+++ b/pkgs/development/python-modules/exllamav3/default.nix
@@ -21,20 +21,21 @@
   tokenizers,
   torch,
   typing-extensions,
+  xformers,
 }:
 let
   newerThanTuring = lib.filter (version: lib.versionOlder "7.9" version) torch.cudaCapabilities;
 in
-buildPythonPackage (finalAttrs: {
+buildPythonPackage.override { inherit (torch) stdenv; } (finalAttrs: {
   pname = "exllamav3";
-  version = "0.0.25";
+  version = "0.0.38";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "turboderp-org";
     repo = "exllamav3";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-CltM0bQ3mvQwUYulsVByS7mcIIy6O/P1+nq4h5UAO6E=";
+    hash = "sha256-WlHIbnQX1Jd7y5yQzlqXVgBLQ92rnDSWy4z9bEm3WLA=";
   };
 
   pythonRelaxDeps = [
@@ -71,6 +72,7 @@ buildPythonPackage (finalAttrs: {
     tokenizers
     torch
     typing-extensions
+    xformers
   ];
 
   env = lib.optionalAttrs torch.cudaSupport {
