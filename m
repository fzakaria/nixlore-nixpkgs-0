From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tclPackages.tclx: 8.6.3 -> 9.0.0
Date: Sat, 14 Nov 2026 14:49:51 +0000
Message-ID: <588212.patch.16609cd578a6@nixpkgs.nixlore.dev>
In-Reply-To: <588212@nixpkgs.nixlore.dev>
References: <588212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588212/commits/16609cd578a6218e754d694a42a9abc37b9a58c1
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tcl-modules/by-name/tc/tclx/package.nix           | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tcl-modules/by-name/tc/tclx/package.nix b/pkgs/development/tcl-modules/by-name/tc/tclx/package.nix
index 07378a43b9c5..8eeb0294907c 100644
--- a/pkgs/development/tcl-modules/by-name/tc/tclx/package.nix
+++ b/pkgs/development/tcl-modules/by-name/tc/tclx/package.nix
@@ -2,19 +2,24 @@
   lib,
   fetchFromGitHub,
   mkTclDerivation,
+  autoreconfHook,
 }:
 
 mkTclDerivation (finalAttrs: {
   pname = "tclx";
-  version = "8.6.3";
+  version = "9.0.0";
 
   src = fetchFromGitHub {
     owner = "flightaware";
     repo = "tclx";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-bzLF6qOF9o24joWnGR7B4S+Doj7zv9iTh/mo50iFbUs=";
+    hash = "sha256-GK/8/tjwGdXVB1HNO2GqPwxnQKYSW0pbZvAYLp5QTqw=";
   };
 
+  nativeBuildInputs = [
+    autoreconfHook
+  ];
+
   # required in order for tclx to properly detect tclx.tcl at runtime
   postInstall =
     let
@@ -24,6 +29,8 @@ mkTclDerivation (finalAttrs: {
       ln -s $prefix/lib/tclx${majorMinorVersion} $prefix/lib/tclx${majorMinorVersion}/tclx${majorMinorVersion}
     '';
 
+  tclRequiresCheck = [ "Tclx" ];
+
   meta = {
     homepage = "https://github.com/flightaware/tclx";
     description = "Tcl extensions";
