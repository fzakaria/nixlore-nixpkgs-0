From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 025/100] psitransfer: use finalAttrs pattern
Date: Sun, 10 Aug 2025 11:52:06 +0000
Message-ID: <432504.patch.f7edcc119579@nixpkgs.nixlore.dev>
In-Reply-To: <432504@nixpkgs.nixlore.dev>
References: <432504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432504/commits/f7edcc11957960987422eef1b9d29268a02b37bf
X-GitHub-Login: Sean-on-Git
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 8a26beb4be4c1b897ba6b794a0a8f1f82cdbe181)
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
