From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] _0verkill: unpin autotools
Date: Tue, 22 Jul 2025 03:15:02 +0000
Message-ID: <427306.patch.84d92db4c402@nixpkgs.nixlore.dev>
In-Reply-To: <427306@nixpkgs.nixlore.dev>
References: <427306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427306/commits/84d92db4c4026291e48ab73c5e8f6e6e8ab12fa2
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/_0/_0verkill/package.nix | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/_0/_0verkill/package.nix b/pkgs/by-name/_0/_0verkill/package.nix
index c23bad6ef5d8..56658d412e1e 100644
--- a/pkgs/by-name/_0/_0verkill/package.nix
+++ b/pkgs/by-name/_0/_0verkill/package.nix
@@ -2,7 +2,7 @@
   lib,
   gccStdenv,
   fetchFromGitHub,
-  autoreconfHook269,
+  autoreconfHook,
   xorgproto,
   libX11,
   libXpm,
@@ -19,7 +19,7 @@ gccStdenv.mkDerivation {
     sha256 = "WO7PN192HhcDl6iHIbVbH7MVMi1Tl2KyQbDa9DWRO6M=";
   };
 
-  nativeBuildInputs = [ autoreconfHook269 ];
+  nativeBuildInputs = [ autoreconfHook ];
   buildInputs = [
     libX11
     xorgproto
@@ -28,10 +28,6 @@ gccStdenv.mkDerivation {
 
   configureFlags = [ "--with-x" ];
 
-  preAutoreconf = ''
-    autoupdate
-  '';
-
   # The code needs an update for gcc-10:
   #   https://github.com/hackndev/0verkill/issues/7
   env.NIX_CFLAGS_COMPILE = "-fcommon";
