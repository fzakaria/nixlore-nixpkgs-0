From: "lordkekz" <lordkekz@lkekz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] eli: Provide libxaw path to fix Noosa and GORTO
Date: Tue, 07 Apr 2026 19:30:24 +0000
Message-ID: <507698.patch.40a8002e7ca2@nixpkgs.nixlore.dev>
In-Reply-To: <507698@nixpkgs.nixlore.dev>
References: <507698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507698/commits/40a8002e7ca23f873724df866ff98d6a8ebccb9d
X-GitHub-Login: lordkekz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/el/eli/package.nix | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/el/eli/package.nix b/pkgs/by-name/el/eli/package.nix
index add70afb5c88..23d283ca5b88 100644
--- a/pkgs/by-name/el/eli/package.nix
+++ b/pkgs/by-name/el/eli/package.nix
@@ -31,6 +31,13 @@ let
       ncurses.dev
     ];
   };
+  libxaw_combined = symlinkJoin {
+    name = "libxaw_combined";
+    paths = [
+      libxaw
+      libxaw.dev
+    ];
+  };
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "eli";
@@ -42,12 +49,12 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   buildInputs = [
-    ncurses
+    curses_combined
     fontconfig
     libx11.dev
     libxt.dev
-    libxaw.dev
     libxext.dev
+    libxaw_combined
   ];
 
   nativeBuildInputs = [
@@ -70,6 +77,7 @@ stdenv.mkDerivation (finalAttrs: {
     configureFlagsArray=(
       --with-tcltk="${tcl} ${tk_combined}"
       --with-curses="${curses_combined}"
+      --with-Xaw="${libxaw_combined}"
     )
     export ODIN_LOCALIPC=1
   '';
