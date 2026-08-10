From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/36] tclPackages.pdf4tcl: use finalAttrs
Date: Mon, 10 Aug 2026 13:22:25 +0000
Message-ID: <551143.patch.9c1a6bb9feb6@nixpkgs.nixlore.dev>
In-Reply-To: <551143@nixpkgs.nixlore.dev>
References: <551143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551143/commits/9c1a6bb9feb63d9c0e7e1d595e8d1db3458c5329
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tcl-modules/by-name/pd/pdf4tcl/package.nix            | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tcl-modules/by-name/pd/pdf4tcl/package.nix b/pkgs/development/tcl-modules/by-name/pd/pdf4tcl/package.nix
index 07d059c042d3..269d5e0203fd 100644
--- a/pkgs/development/tcl-modules/by-name/pd/pdf4tcl/package.nix
+++ b/pkgs/development/tcl-modules/by-name/pd/pdf4tcl/package.nix
@@ -4,12 +4,14 @@
   fetchzip,
 }:
 
-mkTclDerivation rec {
+mkTclDerivation (finalAttrs: {
   pname = "pdf4tcl";
   version = "0.9.4";
 
   src = fetchzip {
-    url = "mirror://sourceforge/pdf4tcl/pdf4tcl${lib.replaceStrings [ "." ] [ "" ] version}.tar.gz";
+    url = "mirror://sourceforge/pdf4tcl/pdf4tcl${
+      lib.replaceStrings [ "." ] [ "" ] finalAttrs.version
+    }.tar.gz";
     hash = "sha256-lmSt0UQDfUef8S7zevAvvbeWB/vd6jLbKz7Y5A7xJm4=";
   };
 
@@ -26,4 +28,4 @@ mkTclDerivation rec {
     license = lib.licenses.tcltk;
     maintainers = with lib.maintainers; [ fgaz ];
   };
-}
+})
