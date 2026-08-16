From: "rnhmjoj" <rnhmjoj@inventati.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] btfs: 3.1 -> 3.2
Date: Sun, 16 Aug 2026 21:34:29 +0000
Message-ID: <553450.patch.6f905623afea@nixpkgs.nixlore.dev>
In-Reply-To: <553450@nixpkgs.nixlore.dev>
References: <553450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553450/commits/6f905623afea7619f6ee9b766461e0b5fa7c2bba
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../bt/btfs/disable-macfuse-extensions.patch  | 31 -------------------
 pkgs/by-name/bt/btfs/package.nix              |  9 ++----
 2 files changed, 2 insertions(+), 38 deletions(-)
 delete mode 100644 pkgs/by-name/bt/btfs/disable-macfuse-extensions.patch

diff --git a/pkgs/by-name/bt/btfs/disable-macfuse-extensions.patch b/pkgs/by-name/bt/btfs/disable-macfuse-extensions.patch
deleted file mode 100644
index 624fd3eb9191..000000000000
--- a/pkgs/by-name/bt/btfs/disable-macfuse-extensions.patch
+++ /dev/null
@@ -1,31 +0,0 @@
-diff --git a/src/btfs.cc b/src/btfs.cc
-index eaac245..6bae7c0 100644
---- a/src/btfs.cc
-+++ b/src/btfs.cc
-@@ -19,6 +19,10 @@ along with BTFS.  If not, see <http://www.gnu.org/licenses/>.
- 
- #define FUSE_USE_VERSION 31
- 
-+#ifdef __APPLE__
-+#define FUSE_DARWIN_ENABLE_EXTENSIONS 0
-+#endif
-+
- #include <cstdlib>
- #include <iostream>
- #include <fstream>
-@@ -733,15 +737,9 @@ btfs_listxattr(const char *path, char *data, size_t len) {
- 	return xattrslen;
- }
- 
--#ifdef __APPLE__
--static int
--btfs_getxattr(const char *path, const char *key, char *value, size_t len,
--		uint32_t position) {
--#else
- static int
- btfs_getxattr(const char *path, const char *key, char *value, size_t len) {
- 	uint32_t position = 0;
--#endif
- 	char xattr[16];
- 	int xattrlen = 0;
- 
diff --git a/pkgs/by-name/bt/btfs/package.nix b/pkgs/by-name/bt/btfs/package.nix
index 4a3652a7b999..1d015577acec 100644
--- a/pkgs/by-name/bt/btfs/package.nix
+++ b/pkgs/by-name/bt/btfs/package.nix
@@ -13,20 +13,15 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "btfs";
-  version = "3.1";
+  version = "3.2";
 
   src = fetchFromGitHub {
     owner = "johang";
     repo = "btfs";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-JuofC4TpbZ56qiUrHeoK607YHVbwqwLGMIdUpsTm9Ic=";
+    sha256 = "sha256-g8ta5T17iKTpdR0wMQe1LU78LTIxwECmf86o4IlVF00=";
   };
 
-  patches = [
-    # https://github.com/johang/btfs/pull/103
-    ./disable-macfuse-extensions.patch
-  ];
-
   nativeBuildInputs = [
     autoreconfHook
     pkg-config
