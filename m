From: "Artemis Tosini" <artemis.tosini@obsidian.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] freebsd.mtree: Fix build for Linux
Date: Thu, 01 Oct 2026 18:38:46 +0000
Message-ID: <569123.patch.661a8f6e6a0c@nixpkgs.nixlore.dev>
In-Reply-To: <569123@nixpkgs.nixlore.dev>
References: <569123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569123/commits/661a8f6e6a0c80be54a97fbcad6c0a6668a89d11
X-GitHub-Login: artemist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/bsd/freebsd/pkgs/mtree.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/mtree.nix b/pkgs/os-specific/bsd/freebsd/pkgs/mtree.nix
index c5a1fdfcdbb8..4cd4de621664 100644
--- a/pkgs/os-specific/bsd/freebsd/pkgs/mtree.nix
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/mtree.nix
@@ -28,6 +28,10 @@ mkDerivation {
 
   postPatch = ''
     ln -s $BSDSRCDIR/contrib/mknod/*.c $BSDSRCDIR/contrib/mknod/*.h $BSDSRCDIR/contrib/mtree
+  ''
+  # compat replaces st_mtimespec with st_mtim, but doesn't do that in a struct member in mtree.h
+  + lib.optionalString stdenv.hostPlatform.isLinux ''
+    substituteInPlace $BSDSRCDIR/contrib/mtree/mtree.h --replace-fail st_mtimespec st_mtim
   '';
 
   preBuild = ''
