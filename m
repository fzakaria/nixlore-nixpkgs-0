From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] buildPerlPackage: use host perl when buildPlatform canExecute hostPlatform
Date: Sat, 28 Nov 2026 18:28:40 +0000
Message-ID: <594667.patch.62bdac2654cc@nixpkgs.nixlore.dev>
In-Reply-To: <594667@nixpkgs.nixlore.dev>
References: <594667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594667/commits/62bdac2654cc72f780d67a3d6ac0f750788d72bd
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../perl-modules/generic/default.nix            | 17 +++++++++++++----
 1 file changed, 13 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/perl-modules/generic/default.nix b/pkgs/development/perl-modules/generic/default.nix
index 54d30ebbc446..f8a18a73e2d9 100644
--- a/pkgs/development/perl-modules/generic/default.nix
+++ b/pkgs/development/perl-modules/generic/default.nix
@@ -61,9 +61,14 @@ lib.throwIf (attrs ? name)
           builder = ./builder.sh;
 
           buildInputs = buildInputs ++ [ perl ];
-          nativeBuildInputs =
-            nativeBuildInputs
-            ++ (if !(stdenv.buildPlatform.canExecute stdenv.hostPlatform) then [ perl.mini ] else [ perl ]);
+          nativeBuildInputs = nativeBuildInputs ++ [
+            (
+              if stdenv.buildPlatform.canExecute stdenv.hostPlatform then
+                perl.__spliced.hostTarget or perl
+              else
+                perl.mini
+            )
+          ];
 
           inherit
             outputs
@@ -74,7 +79,11 @@ lib.throwIf (attrs ? name)
             ;
           env = {
             inherit PERL_AUTOINSTALL AUTOMATED_TESTING PERL_USE_UNSAFE_INC;
-            fullperl = perl.__spliced.buildHost or perl;
+            fullperl =
+              if stdenv.buildPlatform.canExecute stdenv.hostPlatform then
+                perl.__spliced.hostTarget or perl
+              else
+                perl.__spliced.buildHost or perl;
           }
           // env;
 
