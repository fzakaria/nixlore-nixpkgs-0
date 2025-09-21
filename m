From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 048/100] bcg729: fix build with cmake 4
Date: Sun, 21 Sep 2025 05:31:50 +0000
Message-ID: <444862.patch.000ab07c06c6@nixpkgs.nixlore.dev>
In-Reply-To: <444862@nixpkgs.nixlore.dev>
References: <444862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444862/commits/000ab07c06c6fc76b4fd61f578391f52eca6c4c4
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bc/bcg729/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/bc/bcg729/package.nix b/pkgs/by-name/bc/bcg729/package.nix
index f21ffa6b0533..17ef2cdd090d 100644
--- a/pkgs/by-name/bc/bcg729/package.nix
+++ b/pkgs/by-name/bc/bcg729/package.nix
@@ -22,7 +22,11 @@ stdenv.mkDerivation rec {
 
   postPatch = ''
     substituteInPlace CMakeLists.txt \
-      --replace '\$'{exec_prefix}/'$'{CMAKE_INSTALL_LIBDIR} '$'{CMAKE_INSTALL_FULL_LIBDIR}
+      --replace-fail '\$'{exec_prefix}/'$'{CMAKE_INSTALL_LIBDIR} '$'{CMAKE_INSTALL_FULL_LIBDIR}
+
+    # cmake 4 compatibility, upstream has patches but they don't backport cleanly
+    substituteInPlace CMakeLists.txt \
+      --replace-fail "cmake_minimum_required(VERSION 3.1)" "cmake_minimum_required(VERSION 3.10)"
   '';
 
   meta = {
