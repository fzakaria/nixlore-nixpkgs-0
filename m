From: "rczb" <rc-zb@foxmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shen-sbcl: 39.2 -> 40
Date: Thu, 15 Jan 2026 06:35:43 +0000
Message-ID: <480261.patch.2177c0bc4123@nixpkgs.nixlore.dev>
In-Reply-To: <480261@nixpkgs.nixlore.dev>
References: <480261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480261/commits/2177c0bc4123de1d109f8ea47a08dc86d0cc52e9
X-GitHub-Login: rc-zb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sh/shen-sbcl/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sh/shen-sbcl/package.nix b/pkgs/by-name/sh/shen-sbcl/package.nix
index 4c472eec7239..a8d61806c64d 100644
--- a/pkgs/by-name/sh/shen-sbcl/package.nix
+++ b/pkgs/by-name/sh/shen-sbcl/package.nix
@@ -7,11 +7,11 @@
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "shen-sbcl";
-  version = "39.2";
+  version = "40";
 
   src = fetchzip {
     url = "https://www.shenlanguage.org/Download/S${finalAttrs.version}.zip";
-    hash = "sha256-V6op0G4aEdKifP6L0ho6cy1FPNax+0aE5ltWxT7Xniw=";
+    hash = "sha256-Ldz4NV+1Hf7FCDis+oeDt8mNuMe37jpaBMJlQ1XQaa0=";
   };
 
   nativeBuildInputs = [ sbcl ];
@@ -40,7 +40,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
     # remove interactive prompt during image creation
     substituteInPlace install.lsp \
-      --replace-fail '(Y-OR-N-P "Load Shen Library? ")' '${
+      --replace-fail '(Y-OR-N-P "Load Shen Standard Library? ")' '${
         if installStandardLibrary then "T" else "NIL"
       }'
   '';
