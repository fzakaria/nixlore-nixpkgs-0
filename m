From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 006/100] psitransfer: use finalAttrs pattern
Date: Sun, 03 Aug 2025 14:38:57 +0000
Message-ID: <430657.patch.f312d95cfbed@nixpkgs.nixlore.dev>
In-Reply-To: <430657@nixpkgs.nixlore.dev>
References: <430657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430657/commits/f312d95cfbed4961a6b52145f98e930137054bcf
X-GitHub-Login: fcodes0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ps/psitransfer/package.nix | 21 ++++++++++-----------
 1 file changed, 10 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/ps/psitransfer/package.nix b/pkgs/by-name/ps/psitransfer/package.nix
index 63f57bd75ac8..8da34ca2375c 100644
--- a/pkgs/by-name/ps/psitransfer/package.nix
+++ b/pkgs/by-name/ps/psitransfer/package.nix
@@ -6,18 +6,22 @@
   vips,
 }:
 
-let
+buildNpmPackage (finalAttrs: {
   pname = "psitransfer";
   version = "2.2.0";
+
   src = fetchFromGitHub {
     owner = "psi-4ward";
     repo = "psitransfer";
-    rev = "v${version}";
+    rev = "v${finalAttrs.version}";
     hash = "sha256-5o4QliAXgSZekIy0CNWfEuOxNl0uetL8C8RKUJ8HsNA=";
   };
+
+  npmDepsHash = "sha256-EW/Fej58LE/nbJomPtWvEjDveAUdo0jIWwC+ziN0gy0=";
+
   app = buildNpmPackage {
-    pname = "${pname}-app";
-    inherit version src;
+    pname = "psitransfer-app";
+    inherit (finalAttrs) version src;
 
     npmDepsHash = "sha256-q7E+osWIf6VZ3JvxCXoZYeF28aMgmKP6EzQkksUUjeY=";
 
@@ -31,11 +35,6 @@ let
       cp -r ../public/app $out
     '';
   };
-in
-buildNpmPackage {
-  inherit pname version src;
-
-  npmDepsHash = "sha256-EW/Fej58LE/nbJomPtWvEjDveAUdo0jIWwC+ziN0gy0=";
 
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [
@@ -44,7 +43,7 @@ buildNpmPackage {
 
   postPatch = ''
     rm -r public/app
-    cp -r ${app} public/app
+    cp -r ${finalAttrs.app} public/app
   '';
 
   dontBuild = true;
@@ -56,4 +55,4 @@ buildNpmPackage {
     maintainers = with lib.maintainers; [ hyshka ];
     mainProgram = "psitransfer";
   };
-}
+})
