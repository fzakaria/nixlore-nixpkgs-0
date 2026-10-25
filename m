From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] drawpile: 2.3.0 -> 2.3.1
Date: Sun, 25 Oct 2026 09:55:31 +0000
Message-ID: <578727.patch.375afc185024@nixpkgs.nixlore.dev>
In-Reply-To: <578727@nixpkgs.nixlore.dev>
References: <578727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578727/commits/375afc1850243132712b60bb49e0b5ce2dba5fc5
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dr/drawpile/package.nix | 19 ++++---------------
 1 file changed, 4 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/dr/drawpile/package.nix b/pkgs/by-name/dr/drawpile/package.nix
index c234efddf0dc..1b13bcdf4ee8 100644
--- a/pkgs/by-name/dr/drawpile/package.nix
+++ b/pkgs/by-name/dr/drawpile/package.nix
@@ -8,7 +8,6 @@
   kdePackages,
   rustc,
   rustPlatform,
-  fetchpatch,
 
   # common deps
   libzip,
@@ -67,30 +66,20 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "drawpile";
-  version = "2.3.0";
+  version = "2.3.1";
 
   src = fetchFromGitHub {
     owner = "drawpile";
     repo = "drawpile";
-    rev = finalAttrs.version;
-    sha256 = "sha256-0paLKxAEvlbExq426xTekBt+Dkphx7Wg/AtpYN3f/4w=";
+    tag = finalAttrs.version;
+    hash = "sha256-HkrtucOKOhfql7mvbZJ4NhyWto7EcOFClfLFSvgFA4o=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-u9fRbxKeQSou9Umw4EaqzzzDiN4zhyfx9sWnlZpfpxU=";
+    hash = "sha256-y5XZYe5PM6dK2wtq9zVQkIRE1bZBZSJgJjngcSRr2/k=";
   };
 
-  patches = [
-    # Remove for 2.3.1
-    # QT updated and broke some functionality so we have to get the commit that fixes it from upstream
-    (fetchpatch {
-      name = "qt-6.10.1.patch";
-      url = "https://github.com/drawpile/Drawpile/commit/c4f69f79b1cb0d25e68b49e807ce6773ddb9dd3c.patch";
-      hash = "sha256-Z8mcPux8tvK5y1GirfKq1X9+kxHDIrnSLTd2MCSIxTg=";
-    })
-  ];
-
   nativeBuildInputs = [
     cargo
     pkg-config
