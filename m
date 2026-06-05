From: "Jack Rosenberg" <mail@jackr.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bindfs: drop fuse2
Date: Fri, 05 Jun 2026 11:28:13 +0000
Message-ID: <528357.patch.3f00ce6ea27e@nixpkgs.nixlore.dev>
In-Reply-To: <528357@nixpkgs.nixlore.dev>
References: <528357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528357/commits/3f00ce6ea27e7a67de93ac0be267cdeb461f1023
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/bindfs/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bi/bindfs/package.nix b/pkgs/by-name/bi/bindfs/package.nix
index 5cc6c5028bc2..fb6eeba43b53 100644
--- a/pkgs/by-name/bi/bindfs/package.nix
+++ b/pkgs/by-name/bi/bindfs/package.nix
@@ -5,8 +5,8 @@
   fetchpatch,
   autoreconfHook,
   pkg-config,
-  fuse,
   fuse3,
+  macfuse-stubs,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -35,7 +35,7 @@ stdenv.mkDerivation (finalAttrs: {
     pkg-config
   ];
 
-  buildInputs = if stdenv.hostPlatform.isDarwin then [ fuse ] else [ fuse3 ];
+  buildInputs = if stdenv.hostPlatform.isDarwin then [ macfuse-stubs ] else [ fuse3 ];
 
   configureFlags = lib.optional stdenv.hostPlatform.isDarwin "--disable-macos-fs-link";
 
