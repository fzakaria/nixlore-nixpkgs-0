From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] miktex: fix pdflatex segfault
Date: Tue, 10 Feb 2026 14:36:14 +0000
Message-ID: <489104.patch.f86fc65fd47a@nixpkgs.nixlore.dev>
In-Reply-To: <489104@nixpkgs.nixlore.dev>
References: <489104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489104/commits/f86fc65fd47af4e14423e59d4cde7871668bb92a
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/miktex/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mi/miktex/package.nix b/pkgs/by-name/mi/miktex/package.nix
index 466602d9e82f..b8d2d2edf67c 100644
--- a/pkgs/by-name/mi/miktex/package.nix
+++ b/pkgs/by-name/mi/miktex/package.nix
@@ -135,6 +135,10 @@ stdenv.mkDerivation (finalAttrs: {
 
     substituteInPlace Programs/TeXAndFriends/omega/otps/source/outocp.c \
       --replace-fail 'fprintf(stderr, s);' 'fprintf(stderr, "%s", s);'
+
+    # we use unsigned-char for all platform
+    substituteInPlace Programs/TeXAndFriends/Knuth/web/CMakeLists.txt \
+      --replace-fail '--using-namespace=MiKTeX::TeXAndFriends' '--using-namespace=MiKTeX::TeXAndFriends --chars-are-unsigned'
   '';
 
   strictDeps = true;
@@ -200,9 +204,9 @@ stdenv.mkDerivation (finalAttrs: {
   env = {
     LANG = "C.UTF-8";
     MIKTEX_REPOSITORY = "file://${miktexLocalRepository}/";
-    # force char to be unsigned on none x86 systems
+    # Force use of unsigned char for all platform
     # See https://github.com/MiKTeX/miktex/issues/1440
-    NIX_CFLAGS_COMPILE = "-fsigned-char";
+    NIX_CFLAGS_COMPILE = "-funsigned-char";
   };
 
   enableParallelBuilding = false;
