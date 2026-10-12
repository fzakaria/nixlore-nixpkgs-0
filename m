From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cernlib: fix build with gfortran 16
Date: Mon, 12 Oct 2026 09:28:19 +0000
Message-ID: <573126.patch.2be961940d22@nixpkgs.nixlore.dev>
In-Reply-To: <573126@nixpkgs.nixlore.dev>
References: <573126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573126/commits/2be961940d220e3cb412f5adf133c6351268dfb2
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ce/cernlib/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ce/cernlib/package.nix b/pkgs/by-name/ce/cernlib/package.nix
index e029773d7c89..e964d8815677 100644
--- a/pkgs/by-name/ce/cernlib/package.nix
+++ b/pkgs/by-name/ce/cernlib/package.nix
@@ -32,6 +32,11 @@ stdenv.mkDerivation rec {
     substituteInPlace CMakeLists.txt \
       --replace-fail "find_program ( SED NAMES gsed" "find_program ( SED NAMES sed"
 
+    # gfortran 16 Fortran 2023 SPLIT intrinsic shadows DIVON SPLIT unless declared EXTERNAL.
+    # https://github.com/gcc-mirror/gcc/commit/fa6c9c2e483ba1707b6ac83010e4ae47c9100b21
+    substituteInPlace mathlib/gen/divon/recpar.F \
+      --replace-fail "      LOGICAL TERMNL" $'      LOGICAL TERMNL\n      EXTERNAL SPLIT'
+
     # termio.h is not found. Use the POSIX header
     substituteInPlace packlib/cspack/tcpaw/tcpaw.c \
       --replace-fail "#include <termio.h>" "#include <termios.h>" \
