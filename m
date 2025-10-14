From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] gpgme: remove qgpgme-related code
Date: Tue, 14 Oct 2025 08:16:59 +0000
Message-ID: <451898.patch.e892e1573fca@nixpkgs.nixlore.dev>
In-Reply-To: <451898@nixpkgs.nixlore.dev>
References: <451898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451898/commits/e892e1573fca6e9c443526c32ee61dba4423c5e9
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/gpgme/default.nix | 11 ++---------
 1 file changed, 2 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/libraries/gpgme/default.nix b/pkgs/development/libraries/gpgme/default.nix
index 2b3c7d93d853..5d9ad94c4cc2 100644
--- a/pkgs/development/libraries/gpgme/default.nix
+++ b/pkgs/development/libraries/gpgme/default.nix
@@ -12,7 +12,6 @@
   which,
   texinfo,
   buildPackages,
-  qtbase ? null,
   # only for passthru.tests
   libsForQt5,
   qt6Packages,
@@ -54,8 +53,7 @@ stdenv.mkDerivation rec {
     libassuan
     libgpg-error
     pth
-  ]
-  ++ lib.optionals (qtbase != null) [ qtbase ];
+  ];
 
   nativeCheckInputs = [ which ];
 
@@ -75,11 +73,8 @@ stdenv.mkDerivation rec {
   ++ lib.optionals stdenv.hostPlatform.isDarwin [ "--disable-gpg-test" ];
 
   env.NIX_CFLAGS_COMPILE = toString (
-    # qgpgme uses Q_ASSERT which retains build inputs at runtime unless
-    # debugging is disabled
-    lib.optional (qtbase != null) "-DQT_NO_DEBUG"
     # https://www.gnupg.org/documentation/manuals/gpgme/Largefile-Support-_0028LFS_0029.html
-    ++ lib.optional stdenv.hostPlatform.is32bit "-D_FILE_OFFSET_BITS=64"
+    lib.optional stdenv.hostPlatform.is32bit "-D_FILE_OFFSET_BITS=64"
   );
 
   enableParallelBuilding = true;
@@ -101,8 +96,6 @@ stdenv.mkDerivation rec {
   };
 
   meta = with lib; {
-    # fatal error: 'QtCore/qcompare.h' file not found
-    broken = qtbase != null && stdenv.hostPlatform.isDarwin;
     homepage = "https://gnupg.org/software/gpgme/index.html";
     changelog = "https://git.gnupg.org/cgi-bin/gitweb.cgi?p=gpgme.git;f=NEWS;hb=gpgme-${version}";
     description = "Library for making GnuPG easier to use";
