From: "nartsisss" <nartsiss@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nak: remove unused fuse3, fix darwin build
Date: Sun, 08 Nov 2026 22:43:07 +0000
Message-ID: <585160.patch.a9be8edc5633@nixpkgs.nixlore.dev>
In-Reply-To: <585160@nixpkgs.nixlore.dev>
References: <585160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585160/commits/a9be8edc563353b8b907d9d24e4d02ebb5353b31
X-GitHub-Login: nartsisss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/na/nak/package.nix | 13 +------------
 1 file changed, 1 insertion(+), 12 deletions(-)

diff --git a/pkgs/by-name/na/nak/package.nix b/pkgs/by-name/na/nak/package.nix
index 3203c6c926f0..c0d81b9c0788 100644
--- a/pkgs/by-name/na/nak/package.nix
+++ b/pkgs/by-name/na/nak/package.nix
@@ -2,8 +2,6 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
-  pkg-config,
-  fuse3,
   versionCheckHook,
   nix-update-script,
 }:
@@ -27,16 +25,7 @@ buildGoModule (finalAttrs: {
     "-X main.version=${finalAttrs.version}"
   ];
 
-  nativeBuildInputs = [
-    pkg-config
-  ];
-
-  buildInputs = [
-    fuse3
-  ];
-
-  tags = [ "fuse3" ];
-  env.CGO_CFLAGS = "-I${lib.getDev fuse3}/include/fuse3";
+  subPackages = [ "." ];
 
   # Integration tests fail (requires connection to relays)
   doCheck = false;
