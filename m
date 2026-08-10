From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/36] tclPackages.vectcl: use finalAttrs
Date: Mon, 10 Aug 2026 13:22:39 +0000
Message-ID: <551143.patch.11faace384d8@nixpkgs.nixlore.dev>
In-Reply-To: <551143@nixpkgs.nixlore.dev>
References: <551143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551143/commits/11faace384d883c18767aac70cd781cc82dec6c0
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tcl-modules/by-name/ve/vectcl/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tcl-modules/by-name/ve/vectcl/package.nix b/pkgs/development/tcl-modules/by-name/ve/vectcl/package.nix
index fbfde044f789..3aa37723127e 100644
--- a/pkgs/development/tcl-modules/by-name/ve/vectcl/package.nix
+++ b/pkgs/development/tcl-modules/by-name/ve/vectcl/package.nix
@@ -5,14 +5,14 @@
   tcl,
 }:
 
-mkTclDerivation rec {
+mkTclDerivation (finalAttrs: {
   pname = "vectcl";
   version = "0.3";
 
   src = fetchFromGitHub {
     owner = "auriocus";
     repo = "VecTcl";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-nPs16Jy6KMEdupWJNhgYqosuW5Dlpb/dxxTrLpRbYf0=";
   };
 
@@ -25,4 +25,4 @@ mkTclDerivation rec {
     license = lib.licenses.tcltk;
     broken = tcl.isTcl9;
   };
-}
+})
