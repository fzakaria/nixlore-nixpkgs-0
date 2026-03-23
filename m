From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] goupile: 3.12.1 -> 3.12.4
Date: Mon, 23 Mar 2026 13:18:07 +0000
Message-ID: <502640.patch.5143dec51a09@nixpkgs.nixlore.dev>
In-Reply-To: <502640@nixpkgs.nixlore.dev>
References: <502640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502640/commits/5143dec51a09916c657d9f01470d15a75923fe0a
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add missing updateScript

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 pkgs/by-name/go/goupile/package.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/goupile/package.nix b/pkgs/by-name/go/goupile/package.nix
index 91bf214ed0ab..00887513597c 100644
--- a/pkgs/by-name/go/goupile/package.nix
+++ b/pkgs/by-name/go/goupile/package.nix
@@ -12,6 +12,8 @@
   # https://goupile.org/en/build recommends a Paranoid build
   # which is not bit by bit reproducible, whereas others are
   profile ? "Paranoid",
+
+  nix-update-script,
 }:
 
 assert lib.assertOneOf "profile" profile [
@@ -25,14 +27,14 @@ let
 in
 stdenv'.mkDerivation (finalAttrs: {
   pname = "goupile";
-  version = "3.12.1";
+  version = "3.12.4";
 
   # https://github.com/Koromix/rygel/tags
   src = fetchFromGitHub {
     owner = "Koromix";
     repo = "rygel";
     tag = "goupile/${finalAttrs.version}";
-    hash = "sha256-Pn/0tjezVKJedAtqj69avxeIK2l3l9FGioYSyEao12E=";
+    hash = "sha256-2lHCOsvjTZeRkboefIdyh7JoSmes3KgvjFnXKnQ4On4=";
   };
 
   nativeBuildInputs = [
@@ -65,7 +67,10 @@ stdenv'.mkDerivation (finalAttrs: {
   versionCheckProgramArg = "--version";
   nativeInstallCheckInputs = [ versionCheckHook ];
 
-  passthru.tests = { inherit (nixosTests) goupile; };
+  passthru = {
+    tests = { inherit (nixosTests) goupile; };
+    updateScript = nix-update-script { extraArgs = [ "--version-regex=goupile/(.*)" ]; };
+  };
 
   meta = {
     changelog = "https://github.com/Koromix/rygel/blob/${finalAttrs.src.rev}/src/goupile/CHANGELOG.md";
