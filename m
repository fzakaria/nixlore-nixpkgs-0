From: "Boosted-Bonobo" <243080157+Boosted-Bonobo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libtorrent-rasterbar-2_1_x: build dependencies with a newer C standard
Date: Thu, 12 Nov 2026 18:31:20 +0000
Message-ID: <587301.patch.3b91a8567135@nixpkgs.nixlore.dev>
In-Reply-To: <587301@nixpkgs.nixlore.dev>
References: <587301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587301/commits/3b91a85671358a835b53b7d903c98633e958f1e5
X-GitHub-Login: Boosted-Bonobo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libtorrent-rasterbar-2_1_x/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/li/libtorrent-rasterbar-2_1_x/package.nix b/pkgs/by-name/li/libtorrent-rasterbar-2_1_x/package.nix
index 246f1326963d..f9d1f359af60 100644
--- a/pkgs/by-name/li/libtorrent-rasterbar-2_1_x/package.nix
+++ b/pkgs/by-name/li/libtorrent-rasterbar-2_1_x/package.nix
@@ -57,6 +57,10 @@ stdenv.mkDerivation (finalAttrs: {
 
     substituteInPlace cmake/Modules/GeneratePkgConfig/pkg-config.cmake.in \
       --replace-fail '$'{prefix}/@_INSTALL_LIBDIR@ @_INSTALL_FULL_LIBDIR@
+
+    substituteInPlace deps/libdatachannel/deps/libjuice/CMakeLists.txt --replace-fail "set(CMAKE_C_STANDARD 11)" ""
+    substituteInPlace deps/libdatachannel/deps/libsrtp/CMakeLists.txt --replace-fail "set(CMAKE_C_STANDARD 99)" ""
+    substituteInPlace deps/libdatachannel/deps/usrsctp/CMakeLists.txt --replace-fail "-std=c99" ""
   '';
 
   postInstall = ''
