From: "Sebastian Kowalak" <contact+nix@skowalak.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] paisa: 0.7.4 -> 0.7.8
Date: Wed, 21 Oct 2026 22:35:22 +0000
Message-ID: <577078.patch.b6ae812ff532@nixpkgs.nixlore.dev>
In-Reply-To: <577078@nixpkgs.nixlore.dev>
References: <577078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577078/commits/b6ae812ff532a18e1a9276349599811223b02f5a
X-GitHub-Login: skowalak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/paisa/package.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/pa/paisa/package.nix b/pkgs/by-name/pa/paisa/package.nix
index a5379f97e915..632350ef19c2 100644
--- a/pkgs/by-name/pa/paisa/package.nix
+++ b/pkgs/by-name/pa/paisa/package.nix
@@ -1,6 +1,5 @@
 {
   lib,
-  stdenv,
   buildGoModule,
   buildNpmPackage,
   fetchFromGitHub,
@@ -24,23 +23,23 @@ let
 in
 buildGoModule (finalAttrs: {
   pname = "paisa";
-  version = "0.7.4";
+  version = "0.7.8";
 
   src = fetchFromGitHub {
     owner = "ananthakumaran";
     repo = "paisa";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-GuD0X1Im8pc8arVX/c2KMBZwp/yXyaqPnRObvPe4G5c=";
+    hash = "sha256-UsuHoB+dLx0+VD9DM15rBLu+6gptFyvf9fAqEsauQnQ=";
   };
 
   subPackages = [ "." ];
 
-  vendorHash = "sha256-5jrxI+zSKbopGs5GmGVyqQcMHNZJbCsiFEH/LPXWxpk=";
+  vendorHash = "sha256-th2jxlYseQjkIvu0mbUnNRzAFgHHTrm/lh4+CvonfWc=";
   frontend = buildNpmPackage' {
     pname = "paisa-frontend";
     inherit (finalAttrs) version src;
 
-    npmDepsHash = "sha256-86LvGTSs2PaxrYMGaU7yOUGiAMZY1MfFIexpYVNwvZ8=";
+    npmDepsHash = "sha256-QkYtUk/JhL+KC8/9uSd/oGjsjdmwZl47W2oZh3oRGGA=";
 
     # canvas fails to build with Node 22 (upstream nan/V8 incompatibility).
     # It is only used client-side via pdf-js, so the native binding is never
