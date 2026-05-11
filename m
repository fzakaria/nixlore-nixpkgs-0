From: "Yuxuan Shui" <yshuiv7@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xinit: use full path for xinit
Date: Mon, 11 May 2026 19:30:57 +0000
Message-ID: <519130.patch.66bf4ec27c42@nixpkgs.nixlore.dev>
In-Reply-To: <519130@nixpkgs.nixlore.dev>
References: <519130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519130/commits/66bf4ec27c42b9ae8c5ac6d6cfed52a325b854da
X-GitHub-Login: yshui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xi/xinit/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/xi/xinit/package.nix b/pkgs/by-name/xi/xinit/package.nix
index af3c4a7ccdb3..e30bb50d0eaf 100644
--- a/pkgs/by-name/xi/xinit/package.nix
+++ b/pkgs/by-name/xi/xinit/package.nix
@@ -54,6 +54,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   configureFlags = [
     "--with-xserver=${xorg-server.out}/bin/X"
+    "--with-xinit=${placeholder "out"}/bin/xinit"
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     "--with-launchd=yes"
