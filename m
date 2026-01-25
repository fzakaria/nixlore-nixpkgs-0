From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cccc: mark for removal (`gcc-15` build failure)
Date: Sun, 25 Jan 2026 13:25:43 +0000
Message-ID: <483637.patch.f5c642504689@nixpkgs.nixlore.dev>
In-Reply-To: <483637@nixpkgs.nixlore.dev>
References: <483637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483637/commits/f5c6425046899bebc52de78f7033451c765f393d
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails to build on `master` as https://hydra.nixos.org/build/319888132.

As upstream did not update since 2006 let's mark
it broken for removal.
---
 pkgs/by-name/cc/cccc/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/cc/cccc/package.nix b/pkgs/by-name/cc/cccc/package.nix
index 437a93ea8e5b..e33094ab57d1 100644
--- a/pkgs/by-name/cc/cccc/package.nix
+++ b/pkgs/by-name/cc/cccc/package.nix
@@ -39,6 +39,8 @@ stdenv.mkDerivation rec {
     platforms = lib.platforms.unix;
     maintainers = [ ];
     # The last successful Darwin Hydra build was in 2023
-    broken = stdenv.hostPlatform.isDarwin;
+    # On linux fails to build on gcc-15, needs porting to c23, but
+    # the upstream code did not update since 2006.
+    broken = true;
   };
 }
