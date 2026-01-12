From: "Phillip Seeber" <phillip.seeber@uni-jena.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] molden: ensure gcc15 compatibility
Date: Mon, 12 Jan 2026 12:08:47 +0000
Message-ID: <479318.patch.8c186a0230c0@nixpkgs.nixlore.dev>
In-Reply-To: <479318@nixpkgs.nixlore.dev>
References: <479318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479318/commits/8c186a0230c0164572ee07676b4e4f399a72e048
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/molden/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mo/molden/package.nix b/pkgs/by-name/mo/molden/package.nix
index 12959c85825a..38f529d426e0 100644
--- a/pkgs/by-name/mo/molden/package.nix
+++ b/pkgs/by-name/mo/molden/package.nix
@@ -27,8 +27,8 @@ stdenv.mkDerivation rec {
 
   patches = [ ./dont_register_file_types.patch ];
 
-  # fix build with GCC 14
-  env.NIX_CFLAGS_COMPILE = "-Wno-implicit-function-declaration -Wno-implicit-int -Wno-return-mismatch";
+  # fix build with GCC 14+
+  env.NIX_CFLAGS_COMPILE = "-Wno-implicit-function-declaration -Wno-implicit-int -Wno-return-mismatch -std=gnu17";
 
   postPatch = ''
     substituteInPlace ./makefile --replace '-L/usr/X11R6/lib'  "" \
