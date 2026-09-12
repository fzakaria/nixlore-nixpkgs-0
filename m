From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tclPackages.pgtcl: 3.3.0 -> 3.3.1
Date: Sat, 12 Sep 2026 10:56:22 +0000
Message-ID: <562562.patch.27904c2b3ef6@nixpkgs.nixlore.dev>
In-Reply-To: <562562@nixpkgs.nixlore.dev>
References: <562562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562562/commits/27904c2b3ef6da6f7d766d11688c434d2241c8e8
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tcl-modules/by-name/pg/pgtcl/package.nix          | 11 ++---------
 1 file changed, 2 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/tcl-modules/by-name/pg/pgtcl/package.nix b/pkgs/development/tcl-modules/by-name/pg/pgtcl/package.nix
index 3745883379e9..0c571d62a82e 100644
--- a/pkgs/development/tcl-modules/by-name/pg/pgtcl/package.nix
+++ b/pkgs/development/tcl-modules/by-name/pg/pgtcl/package.nix
@@ -8,22 +8,15 @@
 
 mkTclDerivation (finalAttrs: {
   pname = "pgtcl";
-  version = "3.3.0";
+  version = "3.3.1";
 
   src = fetchFromGitHub {
     owner = "flightaware";
     repo = "Pgtcl";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-rvGtQRmbWnvMGfPf7azjAdeVppjthTmFLuROBKZaD+A=";
+    hash = "sha256-+1qwU5ukbaeTHoOIIj1xU9XR7AvtkHnssIcNLLFDLjY=";
   };
 
-  # Fix Tcl9 stubs build
-  # https://github.com/flightaware/Pgtcl/pull/62
-  postPatch = ''
-    substituteInPlace generic/pgtcl.c \
-      --replace-fail 'Tcl_InitStubs(interp, "8.1"' 'Tcl_InitStubs(interp, "8.1-"'
-  '';
-
   nativeBuildInputs = [
     autoreconfHook
   ];
