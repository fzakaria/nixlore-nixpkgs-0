From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 33/36] tcl.mkTclDerivation: use getExe' instead of getBin
Date: Mon, 10 Aug 2026 13:22:47 +0000
Message-ID: <551143.patch.5b04bd13bbfe@nixpkgs.nixlore.dev>
In-Reply-To: <551143@nixpkgs.nixlore.dev>
References: <551143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551143/commits/5b04bd13bbfea7a5ee8a7e34d014c22a9e4ff777
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/tcl/mk-tcl-derivation.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/tcl/mk-tcl-derivation.nix b/pkgs/development/interpreters/tcl/mk-tcl-derivation.nix
index 27dcc11502fd..f73d80849e9b 100644
--- a/pkgs/development/interpreters/tcl/mk-tcl-derivation.nix
+++ b/pkgs/development/interpreters/tcl/mk-tcl-derivation.nix
@@ -7,7 +7,7 @@
 
 let
   inherit (tcl) stdenv;
-  inherit (lib) getBin optionalAttrs;
+  inherit (lib) getExe' optionalAttrs;
 
   defaultTclPkgConfigureFlags = [
     "--with-tcl=${tcl}/lib"
@@ -72,7 +72,7 @@ lib.extendMkDerivation {
             configureFlags;
 
         env = {
-          TCLSH = "${getBin tcl}/bin/tclsh";
+          TCLSH = "${getExe' tcl "tclsh"}";
         }
         // args.env or { };
 
