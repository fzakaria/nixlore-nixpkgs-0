From: =?utf-8?q?Christian_K=C3=B6gler?= <ck3d@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] neovide: make LD_LIBRARY_PATH wrapping Linux-only
Date: Sun, 31 May 2026 17:51:04 +0000
Message-ID: <526442.patch.645bd47dee11@nixpkgs.nixlore.dev>
In-Reply-To: <526442@nixpkgs.nixlore.dev>
References: <526442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526442/commits/645bd47dee11748213c19675d45f0a7b0eeda93b
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The wrapProgram for LD_LIBRARY_PATH is only needed on Linux;
don't install it on Darwin (or other platforms).
---
 pkgs/by-name/ne/neovide/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ne/neovide/package.nix b/pkgs/by-name/ne/neovide/package.nix
index 876d3652a770..4cf2e11ab585 100644
--- a/pkgs/by-name/ne/neovide/package.nix
+++ b/pkgs/by-name/ne/neovide/package.nix
@@ -106,7 +106,8 @@ rustPlatform.buildRustPackage.override { stdenv = clangStdenv; } (finalAttrs: {
       # library skia embeds the path to its sources
       remove-references-to -t "$SKIA_SOURCE_DIR" \
         $out/bin/neovide
-
+    ''
+    + lib.optionalString stdenv.hostPlatform.isLinux ''
       wrapProgram $out/bin/neovide \
         --prefix LD_LIBRARY_PATH : ${libPath}
     '';
