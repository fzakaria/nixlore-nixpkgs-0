From: "Alexandre Esteves" <alexfmpe@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 008/100] fontforge: fix build with llvm 22
Date: Thu, 06 Aug 2026 12:54:10 +0000
Message-ID: <549867.patch.e48514a021aa@nixpkgs.nixlore.dev>
In-Reply-To: <549867@nixpkgs.nixlore.dev>
References: <549867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549867/commits/e48514a021aac2255767c189ee4a4afbed0998a1
X-GitHub-Login: dadada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/fontforge/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/fo/fontforge/package.nix b/pkgs/by-name/fo/fontforge/package.nix
index 4cdcfacbb326..8197a82a0c25 100644
--- a/pkgs/by-name/fo/fontforge/package.nix
+++ b/pkgs/by-name/fo/fontforge/package.nix
@@ -82,7 +82,12 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   # do not use x87's 80-bit arithmetic, rounding errors result in very different font binaries
-  env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.hostPlatform.isi686 "-msse2 -mfpmath=sse";
+  env.NIX_CFLAGS_COMPILE = lib.join " " (
+    [
+      "-Wno-error=incompatible-pointer-types"
+    ]
+    ++ lib.optional stdenv.hostPlatform.isi686 "-msse2 -mfpmath=sse"
+  );
 
   strictDeps = true;
 
