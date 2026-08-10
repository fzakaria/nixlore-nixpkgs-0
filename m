From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/36] tclPackages.bwidget: use finalAttrs, hash
Date: Mon, 10 Aug 2026 13:22:21 +0000
Message-ID: <551143.patch.86c4e523776d@nixpkgs.nixlore.dev>
In-Reply-To: <551143@nixpkgs.nixlore.dev>
References: <551143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551143/commits/86c4e523776d9e86c5b6ccf83894033b2b12cea2
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tcl-modules/by-name/bw/bwidget/package.nix       | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/tcl-modules/by-name/bw/bwidget/package.nix b/pkgs/development/tcl-modules/by-name/bw/bwidget/package.nix
index f1acf555e6ce..79a84ec3387a 100644
--- a/pkgs/development/tcl-modules/by-name/bw/bwidget/package.nix
+++ b/pkgs/development/tcl-modules/by-name/bw/bwidget/package.nix
@@ -5,21 +5,21 @@
   tk,
 }:
 
-mkTclDerivation rec {
+mkTclDerivation (finalAttrs: {
   pname = "bwidget";
   version = "1.10.0";
 
   src = fetchurl {
-    url = "mirror://sourceforge/tcllib/bwidget-${version}.tar.gz";
-    sha256 = "sha256-61sCvsua+Iv3SldHhd4eMpzzCjZ5EVMJOnkRT6xRw60=";
+    url = "mirror://sourceforge/tcllib/bwidget-${finalAttrs.version}.tar.gz";
+    hash = "sha256-61sCvsua+Iv3SldHhd4eMpzzCjZ5EVMJOnkRT6xRw60=";
   };
 
   dontBuild = true;
   propagatedBuildInputs = [ tk ];
 
   installPhase = ''
-    mkdir -p "$out/lib/bwidget${version}"
-    cp -R *.tcl lang images "$out/lib/bwidget${version}"
+    mkdir -p "$out/lib/bwidget${finalAttrs.version}"
+    cp -R *.tcl lang images "$out/lib/bwidget${finalAttrs.version}"
   '';
 
   meta = {
@@ -29,4 +29,4 @@ mkTclDerivation rec {
     license = lib.licenses.tcltk;
     platforms = lib.platforms.unix;
   };
-}
+})
