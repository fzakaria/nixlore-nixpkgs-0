From: "Alexandre Esteves" <alexfmpe@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] gbenchmark: fix build with llvm 22
Date: Fri, 27 Feb 2026 08:28:43 +0000
Message-ID: <494634.patch.1b539713f395@nixpkgs.nixlore.dev>
In-Reply-To: <494634@nixpkgs.nixlore.dev>
References: <494634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494634/commits/1b539713f395098dcf597451cca1d779e32e7642
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gb/gbenchmark/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/gb/gbenchmark/package.nix b/pkgs/by-name/gb/gbenchmark/package.nix
index a35f4781dba1..0c9e020871ed 100644
--- a/pkgs/by-name/gb/gbenchmark/package.nix
+++ b/pkgs/by-name/gb/gbenchmark/package.nix
@@ -52,7 +52,12 @@ stdenv.mkDerivation (finalAttrs: {
     #
     # This might be a problem with our Clang, as it does not reproduce
     # with Xcode, but we just work around it by silencing the warning.
-    NIX_CFLAGS_COMPILE = lib.optionalString stdenv.cc.isClang "-Wno-c++17-attribute-extensions";
+    NIX_CFLAGS_COMPILE = lib.join " " (
+      [
+        "-Wno-error=c2y-extensions"
+      ]
+      ++ lib.optional stdenv.cc.isClang "-Wno-c++17-attribute-extensions"
+    );
   }
   // lib.optionalAttrs stdenv.hostPlatform.isGnu {
     # For test:locale_impermeability_test
