From: "Darth" <38585780+techie2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libcddb: fix getsockopt type (socklen_t)
Date: Fri, 28 Nov 2025 18:42:01 +0000
Message-ID: <466018.patch.7ffa91e7129e@nixpkgs.nixlore.dev>
In-Reply-To: <466018@nixpkgs.nixlore.dev>
References: <466018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466018/commits/7ffa91e7129efb4818a1aa4ae6d163db0458d6de
X-GitHub-Login: techie2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The libcddb build was failing due to incorrect type usage in
`getsockopt()`. This patch replaces `size_t` with `socklen_t` for
the length argument, which is the correct type per POSIX.

This resolves build issues on modern Linux systems.

Patch added: pkgs/by-name/li/libcddb/fix-getsockopt.patch

Changelog: libcddb: fix getsockopt type for compatibility
---
 pkgs/by-name/li/libcddb/fix-getsockopt.patch | 11 +++++++++++
 pkgs/by-name/li/libcddb/package.nix          |  4 ++++
 2 files changed, 15 insertions(+)
 create mode 100644 pkgs/by-name/li/libcddb/fix-getsockopt.patch

diff --git a/pkgs/by-name/li/libcddb/fix-getsockopt.patch b/pkgs/by-name/li/libcddb/fix-getsockopt.patch
new file mode 100644
index 000000000000..0ebd28a398bd
--- /dev/null
+++ b/pkgs/by-name/li/libcddb/fix-getsockopt.patch
@@ -0,0 +1,11 @@
+--- libcddb-original/lib/cddb_net.c     2025-11-28 17:17:41.878439664 +0000
++++ libcddb-fixed/lib/cddb_net.c        2025-11-28 17:35:16.257511694 +0000
+@@ -305,7 +305,7 @@
+             int rv;
+             fd_set wfds;
+             struct timeval tv;
+-            size_t l;
++            socklen_t l;
+ 
+             /* set up select time out */
+             tv.tv_sec = timeout;
diff --git a/pkgs/by-name/li/libcddb/package.nix b/pkgs/by-name/li/libcddb/package.nix
index 0830491431cb..67020b693fb9 100644
--- a/pkgs/by-name/li/libcddb/package.nix
+++ b/pkgs/by-name/li/libcddb/package.nix
@@ -14,6 +14,10 @@ stdenv.mkDerivation rec {
     sha256 = "0fr21a7vprdyy1bq6s99m0x420c9jm5fipsd63pqv8qyfkhhxkim";
   };
 
+  patches = [
+    ./fix-getsockopt.patch
+  ];
+
   buildInputs = [ libiconv ];
 
   configureFlags = lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform) [
