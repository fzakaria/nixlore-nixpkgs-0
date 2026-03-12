From: "rczb" <rc-zb@foxmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] racket{,-minimal}: update platforms and badPlatforms
Date: Thu, 12 Mar 2026 06:03:20 +0000
Message-ID: <499158.patch.e3d8f2c8eb3a@nixpkgs.nixlore.dev>
In-Reply-To: <499158@nixpkgs.nixlore.dev>
References: <499158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499158/commits/e3d8f2c8eb3a70c524555ba0e67801b2aa9f8b37
X-GitHub-Login: rc-zb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/racket/minimal.nix | 5 +++++
 pkgs/by-name/ra/racket/package.nix | 2 +-
 2 files changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ra/racket/minimal.nix b/pkgs/by-name/ra/racket/minimal.nix
index 05d203da2750..6b047e3e8f06 100644
--- a/pkgs/by-name/ra/racket/minimal.nix
+++ b/pkgs/by-name/ra/racket/minimal.nix
@@ -160,5 +160,10 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [ rc-zb ];
     mainProgram = "racket";
     platforms = lib.platforms.all;
+    /*
+      > checking size of void *... 0
+      > Something has gone wrong getting the pointer size; see config.log
+    */
+    badPlatforms = lib.platforms.darwin;
   };
 })
diff --git a/pkgs/by-name/ra/racket/package.nix b/pkgs/by-name/ra/racket/package.nix
index 6a21275de5ab..c3514b63bb58 100644
--- a/pkgs/by-name/ra/racket/package.nix
+++ b/pkgs/by-name/ra/racket/package.nix
@@ -127,7 +127,7 @@ minimal.overrideAttrs (
         libraries support applications from web servers and databases to
         GUIs and charts.
       '';
-      platforms = lib.platforms.unix;
+      badPlatforms = [ ];
     };
   }
 )
