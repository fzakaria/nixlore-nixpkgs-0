From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] libtorrent-rasterbar-1_2_x: fix build on darwin
Date: Mon, 23 Nov 2026 16:21:18 +0000
Message-ID: <592180.patch.c61790acfc19@nixpkgs.nixlore.dev>
In-Reply-To: <592180@nixpkgs.nixlore.dev>
References: <592180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592180/commits/c61790acfc19e0501a9cdbaf491e0f54e8e07226
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 .../by-name/li/libtorrent-rasterbar-1_2_x/package.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libtorrent-rasterbar-1_2_x/package.nix b/pkgs/by-name/li/libtorrent-rasterbar-1_2_x/package.nix
index 31257990f36d..7f217a4ab320 100644
--- a/pkgs/by-name/li/libtorrent-rasterbar-1_2_x/package.nix
+++ b/pkgs/by-name/li/libtorrent-rasterbar-1_2_x/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   pkg-config,
   autoreconfHook,
+  cctools,
   zlib,
   boost186,
   openssl,
@@ -73,6 +74,15 @@ stdenv.mkDerivation {
 
   preConfigure = ''
     configureFlagsArray+=('PYTHON_INSTALL_PARAMS=--prefix=$(DESTDIR)$(prefix) --single-version-externally-managed --record=installed-files.txt')
+  ''
+  # the python bindings build with b2's darwin toolset, which defaults to g++
+  # and to the GNU libtool that autoreconfHook puts on PATH;
+  # boostPython is built untagged, the -mt name is MacPorts'
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
+    substituteInPlace Jamfile \
+      --replace-fail '<name>boost_system-mt' '<name>boost_system'
+    echo "using darwin : : ${stdenv.cc.targetPrefix}c++ : <archiver>${lib.getExe' cctools "libtool"} ;" > "$NIX_BUILD_TOP/user-config.jam"
+    export BOOST_BUILD_USER_CONFIG="$NIX_BUILD_TOP/user-config.jam"
   '';
 
   postInstall = ''
@@ -98,7 +108,6 @@ stdenv.mkDerivation {
     description = "C++ BitTorrent implementation focusing on efficiency and scalability";
     license = lib.licenses.bsd3;
     maintainers = [ ];
-    broken = stdenv.hostPlatform.isDarwin;
     platforms = lib.platforms.unix;
   };
 }
