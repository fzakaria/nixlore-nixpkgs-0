From: "Alex James" <git@alextjam.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] btfs: fix build on Darwin
Date: Sat, 07 Mar 2026 02:41:22 +0000
Message-ID: <497429.patch.d9c55812dd8c@nixpkgs.nixlore.dev>
In-Reply-To: <497429@nixpkgs.nixlore.dev>
References: <497429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497429/commits/d9c55812dd8c572b84392bb09a7268173833ed9a
X-GitHub-Login: al3xtjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../bt/btfs/disable-macfuse-extensions.patch  | 31 +++++++++++++++++++
 pkgs/by-name/bt/btfs/package.nix              |  5 +++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/bt/btfs/disable-macfuse-extensions.patch

diff --git a/pkgs/by-name/bt/btfs/disable-macfuse-extensions.patch b/pkgs/by-name/bt/btfs/disable-macfuse-extensions.patch
new file mode 100644
index 000000000000..624fd3eb9191
--- /dev/null
+++ b/pkgs/by-name/bt/btfs/disable-macfuse-extensions.patch
@@ -0,0 +1,31 @@
+diff --git a/src/btfs.cc b/src/btfs.cc
+index eaac245..6bae7c0 100644
+--- a/src/btfs.cc
++++ b/src/btfs.cc
+@@ -19,6 +19,10 @@ along with BTFS.  If not, see <http://www.gnu.org/licenses/>.
+ 
+ #define FUSE_USE_VERSION 31
+ 
++#ifdef __APPLE__
++#define FUSE_DARWIN_ENABLE_EXTENSIONS 0
++#endif
++
+ #include <cstdlib>
+ #include <iostream>
+ #include <fstream>
+@@ -733,15 +737,9 @@ btfs_listxattr(const char *path, char *data, size_t len) {
+ 	return xattrslen;
+ }
+ 
+-#ifdef __APPLE__
+-static int
+-btfs_getxattr(const char *path, const char *key, char *value, size_t len,
+-		uint32_t position) {
+-#else
+ static int
+ btfs_getxattr(const char *path, const char *key, char *value, size_t len) {
+ 	uint32_t position = 0;
+-#endif
+ 	char xattr[16];
+ 	int xattrlen = 0;
+ 
diff --git a/pkgs/by-name/bt/btfs/package.nix b/pkgs/by-name/bt/btfs/package.nix
index 5f8f48d6aa2c..4a3652a7b999 100644
--- a/pkgs/by-name/bt/btfs/package.nix
+++ b/pkgs/by-name/bt/btfs/package.nix
@@ -22,6 +22,11 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "sha256-JuofC4TpbZ56qiUrHeoK607YHVbwqwLGMIdUpsTm9Ic=";
   };
 
+  patches = [
+    # https://github.com/johang/btfs/pull/103
+    ./disable-macfuse-extensions.patch
+  ];
+
   nativeBuildInputs = [
     autoreconfHook
     pkg-config
