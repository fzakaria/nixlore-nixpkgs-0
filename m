From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/36] tclPackages.tkimg: use finalAttrs
Date: Mon, 10 Aug 2026 13:22:38 +0000
Message-ID: <551143.patch.21eb898c2e50@nixpkgs.nixlore.dev>
In-Reply-To: <551143@nixpkgs.nixlore.dev>
References: <551143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551143/commits/21eb898c2e50648e0aee0f73996946ca272c0eba
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tcl-modules/by-name/tk/tkimg/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tcl-modules/by-name/tk/tkimg/package.nix b/pkgs/development/tcl-modules/by-name/tk/tkimg/package.nix
index 1844af448d08..09f1a9ca08c1 100644
--- a/pkgs/development/tcl-modules/by-name/tk/tkimg/package.nix
+++ b/pkgs/development/tcl-modules/by-name/tk/tkimg/package.nix
@@ -8,12 +8,12 @@
   zlib,
 }:
 
-tcl.mkTclDerivation rec {
+tcl.mkTclDerivation (finalAttrs: {
   pname = "tkimg";
   version = "2.1.1";
 
   src = fetchzip {
-    url = "mirror://sourceforge/tkimg/tkimg/Img-${version}.tar.gz";
+    url = "mirror://sourceforge/tkimg/tkimg/Img-${finalAttrs.version}.tar.gz";
     hash = "sha256-TRtE2/BVrYgkdKtbF06UjLvokokgLGQ/EKDLxhz2Ckw=";
   };
 
@@ -37,4 +37,4 @@ tcl.mkTclDerivation rec {
     platforms = lib.platforms.unix;
     badPlatforms = lib.platforms.darwin;
   };
-}
+})
