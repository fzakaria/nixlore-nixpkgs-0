From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/36] tclPackages.tclx: use finalAttrs, tag
Date: Mon, 10 Aug 2026 13:22:36 +0000
Message-ID: <551143.patch.3c71281a8102@nixpkgs.nixlore.dev>
In-Reply-To: <551143@nixpkgs.nixlore.dev>
References: <551143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551143/commits/3c71281a8102844273d7c8669eaf5ab2768f9241
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tcl-modules/by-name/tc/tclx/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/tcl-modules/by-name/tc/tclx/package.nix b/pkgs/development/tcl-modules/by-name/tc/tclx/package.nix
index a82b75b56faf..07378a43b9c5 100644
--- a/pkgs/development/tcl-modules/by-name/tc/tclx/package.nix
+++ b/pkgs/development/tcl-modules/by-name/tc/tclx/package.nix
@@ -4,21 +4,21 @@
   mkTclDerivation,
 }:
 
-mkTclDerivation rec {
+mkTclDerivation (finalAttrs: {
   pname = "tclx";
   version = "8.6.3";
 
   src = fetchFromGitHub {
     owner = "flightaware";
     repo = "tclx";
-    rev = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-bzLF6qOF9o24joWnGR7B4S+Doj7zv9iTh/mo50iFbUs=";
   };
 
   # required in order for tclx to properly detect tclx.tcl at runtime
   postInstall =
     let
-      majorMinorVersion = lib.versions.majorMinor version;
+      majorMinorVersion = lib.versions.majorMinor finalAttrs.version;
     in
     ''
       ln -s $prefix/lib/tclx${majorMinorVersion} $prefix/lib/tclx${majorMinorVersion}/tclx${majorMinorVersion}
@@ -33,4 +33,4 @@ mkTclDerivation rec {
       fgaz
     ];
   };
-}
+})
