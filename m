From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ete-unwrapped: 0-unstable-2025-08-17 -> 0-unstable-2026-06-21
Date: Mon, 05 Oct 2026 07:45:24 +0000
Message-ID: <570416.patch.1d5d908ba985@nixpkgs.nixlore.dev>
In-Reply-To: <570416@nixpkgs.nixlore.dev>
References: <570416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570416/commits/1d5d908ba985c9cd967a4ee091e8746ebccfc01e
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/et/ete-unwrapped/package.nix | 15 ++++++++-------
 1 file changed, 8 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/et/ete-unwrapped/package.nix b/pkgs/by-name/et/ete-unwrapped/package.nix
index 0cf6e10fe57a..1069804cf01d 100644
--- a/pkgs/by-name/et/ete-unwrapped/package.nix
+++ b/pkgs/by-name/et/ete-unwrapped/package.nix
@@ -12,7 +12,6 @@
   libpng,
   libtheora,
   libx11,
-  lua5_4,
   minizip,
   openal,
   SDL2,
@@ -24,13 +23,14 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "ete-unwrapped";
-  version = "0-unstable-2025-08-17";
+  version = "0-unstable-2026-06-21";
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "etfdevs";
     repo = "ETe";
-    rev = "f6a9fda3b82c1ca8fd4536ae928571e93ff91fcc";
-    hash = "sha256-oTFtUAgkDYtbcw66EFBBFMMUEYWSHYpTAFAv1izqsuo=";
+    rev = "c769004c557e2afabf41f847b32cfb4762ae2521";
+    hash = "sha256-VW7cJb7bRW/IUP2kg2N6cgX2KGo3nFp3NOH8rGFvQwk=";
   };
 
   strictDeps = true;
@@ -49,7 +49,6 @@ stdenv.mkDerivation (finalAttrs: {
     libpng
     libtheora
     libx11
-    lua5_4
     minizip
     openal
     SDL2
@@ -67,9 +66,11 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   postInstall = ''
-    mkdir -p $out/bin
     for f in ete-ded.${arch} ete.${arch}; do
-      mv $out/lib/ete/''${f} $out/bin/''${f}
+      install -Dm755 \
+        "$out/lib/ete/$f" \
+        "$out/bin/$f"
+      rm "$out/lib/ete/$f"
     done
   '';
 
