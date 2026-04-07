From: "daschinmoy21" <daschinmoyy21@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] retroshare: fix build
Date: Tue, 07 Apr 2026 14:27:21 +0000
Message-ID: <507625.patch.256cdc7c521f@nixpkgs.nixlore.dev>
In-Reply-To: <507625@nixpkgs.nixlore.dev>
References: <507625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507625/commits/256cdc7c521f014f2ad28a708d7a646cc608fcc8
X-GitHub-Login: daschinmoy21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/p2p/retroshare/default.nix      | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/pkgs/applications/networking/p2p/retroshare/default.nix b/pkgs/applications/networking/p2p/retroshare/default.nix
index 272a1a78a381..1fd659c48e69 100644
--- a/pkgs/applications/networking/p2p/retroshare/default.nix
+++ b/pkgs/applications/networking/p2p/retroshare/default.nix
@@ -88,6 +88,24 @@ stdenv.mkDerivation rec {
       --replace-fail \
         "LIBSAM3_MAKE_PARAMS =" \
         "LIBSAM3_MAKE_PARAMS = CC=$CC AR=$AR"
+
+    # openpgpsdk uses 'bool' as a variable name, which became a C23 keyword.
+    # Rename it to avoid compile errors with GCC 14+ which defaults to c23.
+    substituteInPlace openpgpsdk/src/openpgpsdk/packet-print.c \
+      --replace-fail \
+        "static void print_boolean(const char *name, unsigned char bool)" \
+        "static void print_boolean(const char *name, unsigned char bool_val)" \
+      --replace-fail "    if(bool)" "    if(bool_val)"
+    # The C source inconsistently uses 'limited_read (bool,' (with a space) on line 1600
+    substituteInPlace openpgpsdk/src/openpgpsdk/packet-parse.c \
+      --replace-fail "unsigned char bool[1]=" 'unsigned char bool_val[1]=' \
+      --replace-fail "limited_read(bool," "limited_read(bool_val," \
+      --replace-fail "limited_read (bool," "limited_read (bool_val," \
+      --replace-fail "!!bool[0]" "!!bool_val[0]"
+
+    # Update cmake version for supportlibs to fix build with newer cmake
+    substituteInPlace supportlibs/udp-discovery-cpp/CMakeLists.txt \
+      --replace-fail "cmake_minimum_required(VERSION 2.8)" "cmake_minimum_required(VERSION 3.5)"
   '';
 
   postInstall = ''
