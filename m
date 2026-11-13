From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] raylib-games: fix build on darwin
Date: Fri, 13 Nov 2026 04:31:43 +0000
Message-ID: <587506.patch.57bd56ffb4de@nixpkgs.nixlore.dev>
In-Reply-To: <587506@nixpkgs.nixlore.dev>
References: <587506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587506/commits/57bd56ffb4de68c8bda46fe49bd779ccd9a72f0a
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/ra/raylib-games/package.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/by-name/ra/raylib-games/package.nix b/pkgs/by-name/ra/raylib-games/package.nix
index 28d63c9a986a..f611214c5079 100644
--- a/pkgs/by-name/ra/raylib-games/package.nix
+++ b/pkgs/by-name/ra/raylib-games/package.nix
@@ -34,6 +34,18 @@ stdenv.mkDerivation {
   buildPhase = ''
     runHook preBuild
     for d in *; do
+      if [ $d == raylife ]; then
+        ${
+          # raylife only has a Linux-specific lowercase makefile, which
+          # this test also finds on case-insensitive filesystems such as
+          # macOS's
+          lib.optionalString stdenv.hostPlatform.isDarwin ''
+            continue
+          ''
+        }
+        mv raylife/src/makefile raylife/src/Makefile
+      fi
+
       if [ -f $d/src/Makefile ]; then
         make -C $d/src
       fi
