From: =?utf-8?q?Stanis=C5=82aw_Pitucha?= <git@viraptor.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bootil: disable on non-intel
Date: Mon, 23 Mar 2026 11:04:35 +0000
Message-ID: <502518.patch.f371790748c2@nixpkgs.nixlore.dev>
In-Reply-To: <502518@nixpkgs.nixlore.dev>
References: <502518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502518/commits/f371790748c211e3ba0dded2cfa70654e061ce36
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Intel vector flags are used by default during build.
---
 pkgs/by-name/bo/bootil/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/bo/bootil/package.nix b/pkgs/by-name/bo/bootil/package.nix
index c2477d72e672..d6174821854b 100644
--- a/pkgs/by-name/bo/bootil/package.nix
+++ b/pkgs/by-name/bo/bootil/package.nix
@@ -47,7 +47,6 @@ stdenv.mkDerivation {
     license = lib.licenses.free;
     maintainers = with lib.maintainers; [ abigailbuccaneer ];
     # Build uses `-msse` and `-mfpmath=sse`
-    platforms = lib.platforms.all;
-    badPlatforms = [ "aarch64-linux" ];
+    platforms = lib.platforms.x86;
   };
 }
