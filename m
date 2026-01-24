From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lv: pin to `-std=gun17`, `gcc-15` build fix
Date: Sat, 24 Jan 2026 12:55:01 +0000
Message-ID: <483357.patch.e529526f9846@nixpkgs.nixlore.dev>
In-Reply-To: <483357@nixpkgs.nixlore.dev>
References: <483357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483357/commits/e529526f984652d651a9c7c14b3da6f5488dca5a
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the change the build fails on `master` as
https://hydra.nixos.org/build/319967619:

    ../src/console.c: In function 'ConsoleGetWindowSize':
    ../src/console.c:218:13: error: too many arguments to function 'tgetnum'; expected 0, have 1
      218 |     WIDTH = tgetnum( "columns" );
          |             ^~~~~~~  ~~~~~~~~~
---
 pkgs/by-name/lv/lv/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/lv/lv/package.nix b/pkgs/by-name/lv/lv/package.nix
index b83d38d41efd..a60851fa7ba9 100644
--- a/pkgs/by-name/lv/lv/package.nix
+++ b/pkgs/by-name/lv/lv/package.nix
@@ -23,6 +23,10 @@ stdenv.mkDerivation {
   nativeBuildInputs = [ autoreconfHook ];
   buildInputs = [ ncurses ];
 
+  # Upstream needs quite a bit of porting to c23:
+  #   https://github.com/ttdoda/lv/issues/3
+  NIX_CFLAGS_COMPILE = "-std=gnu17";
+
   preAutoreconf = "cd src";
   postAutoreconf = "cd ..";
 
