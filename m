From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/13] nak: migrate to fuse3
Date: Sun, 25 Oct 2026 14:53:30 +0000
Message-ID: <578828.patch.a32a822914a1@nixpkgs.nixlore.dev>
In-Reply-To: <578828@nixpkgs.nixlore.dev>
References: <578828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578828/commits/a32a822914a107d3fd4da00148cccca679b02d1b
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/na/nak/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/na/nak/package.nix b/pkgs/by-name/na/nak/package.nix
index b31ef1252a48..3203c6c926f0 100644
--- a/pkgs/by-name/na/nak/package.nix
+++ b/pkgs/by-name/na/nak/package.nix
@@ -3,7 +3,7 @@
   buildGoModule,
   fetchFromGitHub,
   pkg-config,
-  fuse,
+  fuse3,
   versionCheckHook,
   nix-update-script,
 }:
@@ -32,9 +32,12 @@ buildGoModule (finalAttrs: {
   ];
 
   buildInputs = [
-    fuse
+    fuse3
   ];
 
+  tags = [ "fuse3" ];
+  env.CGO_CFLAGS = "-I${lib.getDev fuse3}/include/fuse3";
+
   # Integration tests fail (requires connection to relays)
   doCheck = false;
 
