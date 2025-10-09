From: "XYenon" <i@xyenon.bid>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vte: fix build on darwin
Date: Thu, 09 Oct 2025 08:34:06 +0000
Message-ID: <450213.patch.c672e01080f6@nixpkgs.nixlore.dev>
In-Reply-To: <450213@nixpkgs.nixlore.dev>
References: <450213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450213/commits/c672e01080f6aef66c21d76f0f9b5d571de7446d
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix ../src/termprops.hh:434:36: error: 'to_chars' is unavailable: introduced in macOS 13.3
---
 pkgs/by-name/vt/vte/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/vt/vte/package.nix b/pkgs/by-name/vt/vte/package.nix
index 476b3748ae34..c873530f2037 100644
--- a/pkgs/by-name/vt/vte/package.nix
+++ b/pkgs/by-name/vt/vte/package.nix
@@ -31,6 +31,7 @@
   fast-float,
   nixosTests,
   blackbox-terminal,
+  darwinMinVersionHook,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -85,6 +86,9 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optionals systemdSupport [
     systemd
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    (darwinMinVersionHook "13.3")
   ];
 
   # Required by vte-2.91.pc.
