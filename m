From: "John Ericson" <John.Ericson@Obsidian.Systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tcl: Use `finalAttrs.finalPackage` to avoid needing let-in
Date: Wed, 26 Aug 2026 22:44:54 +0000
Message-ID: <556847.patch.af8f94e442c3@nixpkgs.nixlore.dev>
In-Reply-To: <556847@nixpkgs.nixlore.dev>
References: <556847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556847/commits/af8f94e442c36b2d71dd710b458c25b55315f0bd
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a natural follow-up from
8f39f938d630e18b205f673236b7e5d670b869d8.
---
 pkgs/development/interpreters/tcl/generic.nix | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/interpreters/tcl/generic.nix b/pkgs/development/interpreters/tcl/generic.nix
index 15ed667d3395..3c3b370054e2 100644
--- a/pkgs/development/interpreters/tcl/generic.nix
+++ b/pkgs/development/interpreters/tcl/generic.nix
@@ -226,14 +226,9 @@ let
                                         -format {%Y-%m-%d %H:%M:%S} \
                                         -timezone :America/New_York]") > $out
         '';
+        mkTclDerivation = callPackage ./mk-tcl-derivation.nix { tcl = finalAttrs.finalPackage; };
       };
   });
 
-  mkTclDerivation = callPackage ./mk-tcl-derivation.nix { tcl = baseInterp; };
-
 in
-baseInterp.overrideAttrs (self: {
-  passthru = self.passthru // {
-    inherit mkTclDerivation;
-  };
-})
+baseInterp
