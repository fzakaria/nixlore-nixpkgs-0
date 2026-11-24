From: "Eman Resu" <elevenaka11@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/15] pkgs/python/mk-python-derivation: move platform comparison upwards
Date: Tue, 24 Nov 2026 19:50:40 +0000
Message-ID: <592689.patch.c00c11da486d@nixpkgs.nixlore.dev>
In-Reply-To: <592689@nixpkgs.nixlore.dev>
References: <592689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592689/commits/c00c11da486decefe44ac01c966095552fd19213
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also use the more correct `lib.systems.equals`.
---
 pkgs/development/interpreters/python/mk-python-derivation.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
index 7f00466bd5af..9b3ade378368 100644
--- a/pkgs/development/interpreters/python/mk-python-derivation.nix
+++ b/pkgs/development/interpreters/python/mk-python-derivation.nix
@@ -52,6 +52,8 @@ let
     stringLength
     ;
 
+  buildIsHost = lib.systems.equals stdenv.buildPlatform stdenv.hostPlatform;
+
   leftPadName =
     name: against:
     let
@@ -393,7 +395,7 @@ lib.extendMkDerivation {
           if isBootstrapInstallPackage then bootstrappedPypaFormatHooks else pypaFormatHooks
         )
         # This is a test, however, it should be ran independent of the checkPhase and checkInputs
-        ++ optionals (stdenv.buildPlatform == stdenv.hostPlatform) importsCheckHooks
+        ++ optionals buildIsHost importsCheckHooks
         ++ optionals (
           finalAttrs ? pname
           && finalAttrs ? version
