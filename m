From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] azahar: fix darwin build
Date: Tue, 20 Jan 2026 21:12:53 +0000
Message-ID: <482075.patch.c609ed64d66f@nixpkgs.nixlore.dev>
In-Reply-To: <482075@nixpkgs.nixlore.dev>
References: <482075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482075/commits/c609ed64d66f836fdfa8f05b7ce6a3555979ba99
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 pkgs/by-name/az/azahar/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/az/azahar/package.nix b/pkgs/by-name/az/azahar/package.nix
index 99d0e32b7935..2d8e573b5629 100644
--- a/pkgs/by-name/az/azahar/package.nix
+++ b/pkgs/by-name/az/azahar/package.nix
@@ -7,6 +7,7 @@
   doxygen,
   dynarmic,
   enet,
+  fetchpatch,
   fetchzip,
   fmt,
   ffmpeg_6-headless,
@@ -120,6 +121,14 @@ stdenv.mkDerivation (finalAttrs: {
     moltenvk
   ];
 
+  patches = [
+    (fetchpatch {
+      # Fix darwin build
+      url = "https://github.com/azahar-emu/azahar/pull/1657.patch";
+      hash = "sha256-KtJW/ZtHnyzTC65sM/Cf99onraM+H0q/hAETcIyxb4U=";
+    })
+  ];
+
   postPatch = ''
     # We already know the submodules are present
     substituteInPlace CMakeLists.txt \
