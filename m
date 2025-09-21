From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 041/100] obexftp: fix build with cmake 4
Date: Sun, 21 Sep 2025 05:31:43 +0000
Message-ID: <444862.patch.cdd4a8fb2e25@nixpkgs.nixlore.dev>
In-Reply-To: <444862@nixpkgs.nixlore.dev>
References: <444862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444862/commits/cdd4a8fb2e25b3c203ee42c400d50685d3f25c4e
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ob/obexftp/package.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ob/obexftp/package.nix b/pkgs/by-name/ob/obexftp/package.nix
index 9b1a0186cfc5..584e86f2d405 100644
--- a/pkgs/by-name/ob/obexftp/package.nix
+++ b/pkgs/by-name/ob/obexftp/package.nix
@@ -26,11 +26,16 @@ stdenv.mkDerivation rec {
 
   propagatedBuildInputs = [ openobex ];
 
-  # https://sourceforge.net/p/openobex/bugs/66/
   postPatch = ''
+    # cmake 4 compatibility, upstream is dead
     substituteInPlace CMakeLists.txt \
-      --replace '\$'{prefix}/'$'{CMAKE_INSTALL_LIBDIR} '$'{CMAKE_INSTALL_FULL_LIBDIR} \
-      --replace '\$'{prefix}/'$'{CMAKE_INSTALL_INCLUDEDIR} '$'{CMAKE_INSTALL_FULL_INCLUDEDIR}
+      --replace-fail "cmake_minimum_required( VERSION 3.1 FATAL_ERROR )" "cmake_minimum_required( VERSION 3.10 FATAL_ERROR )" \
+      --replace-fail "cmake_policy ( VERSION 3.1 )" "cmake_policy ( VERSION 3.10 )"
+
+    # https://sourceforge.net/p/openobex/bugs/66/
+    substituteInPlace CMakeLists.txt \
+      --replace-fail '\$'{prefix}/'$'{CMAKE_INSTALL_LIBDIR} '$'{CMAKE_INSTALL_FULL_LIBDIR} \
+      --replace-fail '\$'{prefix}/'$'{CMAKE_INSTALL_INCLUDEDIR} '$'{CMAKE_INSTALL_FULL_INCLUDEDIR}
   '';
 
   # There's no such thing like "bluetooth" library; possibly they meant "bluez" but it links correctly without this.
