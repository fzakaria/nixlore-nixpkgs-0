From: "rnhmjoj" <rnhmjoj@inventati.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] povray: do not use nobody/nogroup
Date: Sun, 12 Apr 2026 21:48:48 +0000
Message-ID: <509391.patch.1f35c7befee1@nixpkgs.nixlore.dev>
In-Reply-To: <509391@nixpkgs.nixlore.dev>
References: <509391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509391/commits/1f35c7befee1c2372b2237ab4bdbf8f9df680702
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Instead of patching the user to nobody, point HOME to TMPDIR, so the
configure script discovers the build user on its own.
---
 pkgs/by-name/po/povray/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/po/povray/package.nix b/pkgs/by-name/po/povray/package.nix
index a1b284a9a339..a2744bfdd56f 100644
--- a/pkgs/by-name/po/povray/package.nix
+++ b/pkgs/by-name/po/povray/package.nix
@@ -51,10 +51,9 @@ stdenv.mkDerivation (finalAttrs: {
     cd unix
     ./prebuild.sh
     cd ..
+    export HOME=$TMPDIR
     sed -i -e 's/^povconfuser.*/povconfuser=$(TMPDIR)\/povray/' Makefile.{am,in}
     sed -i -e 's/^povuser.*/povuser=$(TMPDIR)\/.povray/' Makefile.{am,in}
-    sed -i -e 's/^povowner.*/povowner=nobody/' Makefile.{am,in}
-    sed -i -e 's/^povgroup.*/povgroup=nogroup/' Makefile.{am,in}
   '';
 
   # https://github.com/POV-Ray/povray/issues/460
