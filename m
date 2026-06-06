From: "Colin" <colin@uninsane.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] capnproto: fix static/cross compilation
Date: Sat, 06 Jun 2026 15:22:29 +0000
Message-ID: <528851.patch.e2a1dcb873d7@nixpkgs.nixlore.dev>
In-Reply-To: <528851@nixpkgs.nixlore.dev>
References: <528851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528851/commits/e2a1dcb873d73d1ef6fe8d20c6d2b5b590637364
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes `nix-build -A pkgsCross.aarch64-multiplatform.pkgsStatic.capnproto`

`${binutils}/bin/ar` is an executable for the host platform;
we can't execute it during a build. use the stdenv's `ar` instead.
---
 pkgs/by-name/ca/capnproto/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/ca/capnproto/package.nix b/pkgs/by-name/ca/capnproto/package.nix
index 04a8c602610b..6b5dff1de610 100644
--- a/pkgs/by-name/ca/capnproto/package.nix
+++ b/pkgs/by-name/ca/capnproto/package.nix
@@ -1,5 +1,4 @@
 {
-  binutils,
   lib,
   libucontext,
   pkg-config,
@@ -21,7 +20,7 @@ let
     dontUnpack = true;
     installPhase = ''
       mkdir -p "$out"/lib
-      "${binutils}"/bin/ar r "$out"/lib/libgcc_eh.a
+      ${clangStdenv.cc.targetPrefix}ar r "$out"/lib/libgcc_eh.a
     '';
   };
 in
