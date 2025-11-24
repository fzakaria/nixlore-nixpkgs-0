From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] musl: fetch stdio patch to fix systemd procfs interactions
Date: Mon, 24 Nov 2025 10:51:02 +0000
Message-ID: <464534.patch.cd80e2645862@nixpkgs.nixlore.dev>
In-Reply-To: <464534@nixpkgs.nixlore.dev>
References: <464534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464534/commits/cd80e2645862138cb2f15a27472c328b07cf15fa
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes systemd oomd and user namespacing.
Previously musl would write an empty iovec into unbuffered procfs file
streams, resulting in the kernel rejecting the file write and systemd
throwing errors as a result. Alpine and Fedora already use this patch,
systemd lists this patch as expplicitly required for it to work on musl
following the official upstream musl support.
---
 pkgs/by-name/mu/musl/package.nix              |  4 +++
 ...pty-iovec-when-buffering-is-disabled.patch | 31 +++++++++++++++++++
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/by-name/mu/musl/stdio-skip-empty-iovec-when-buffering-is-disabled.patch

diff --git a/pkgs/by-name/mu/musl/package.nix b/pkgs/by-name/mu/musl/package.nix
index 402b8fbf8123..bef015a0756b 100644
--- a/pkgs/by-name/mu/musl/package.nix
+++ b/pkgs/by-name/mu/musl/package.nix
@@ -94,6 +94,10 @@ stdenv.mkDerivation rec {
       url = "https://www.openwall.com/lists/musl/2025/02/13/1/2";
       hash = "sha256-BiD87k6KTlLr4ep14rUdIZfr2iQkicBYaSTq+p6WBqE=";
     })
+    # required for systemd user namespacing and oomd to work correctly on musl
+    # drop next release
+    # https://git.musl-libc.org/cgit/musl/commit/?id=fde29c04adbab9d5b081bf6717b5458188647f1c
+    ./stdio-skip-empty-iovec-when-buffering-is-disabled.patch
   ];
   CFLAGS = [
     "-fstack-protector-strong"
diff --git a/pkgs/by-name/mu/musl/stdio-skip-empty-iovec-when-buffering-is-disabled.patch b/pkgs/by-name/mu/musl/stdio-skip-empty-iovec-when-buffering-is-disabled.patch
new file mode 100644
index 000000000000..68fbb526b2c5
--- /dev/null
+++ b/pkgs/by-name/mu/musl/stdio-skip-empty-iovec-when-buffering-is-disabled.patch
@@ -0,0 +1,31 @@
+From fde29c04adbab9d5b081bf6717b5458188647f1c Mon Sep 17 00:00:00 2001
+From: Casey Connolly <kcxt@postmarketos.org>
+Date: Wed, 23 Apr 2025 15:06:48 +0200
+Subject: stdio: skip empty iovec when buffering is disabled
+
+When buffering on a FILE is disabled we still send both iovecs, even
+though the first one is always empty. Clean things up by skipping the
+empty iovec instead.
+---
+ src/stdio/__stdio_write.c | 5 +++++
+ 1 file changed, 5 insertions(+)
+
+diff --git a/src/stdio/__stdio_write.c b/src/stdio/__stdio_write.c
+index d2d89475..5356553d 100644
+--- a/src/stdio/__stdio_write.c
++++ b/src/stdio/__stdio_write.c
+@@ -11,6 +11,11 @@ size_t __stdio_write(FILE *f, const unsigned char *buf, size_t len)
+ 	size_t rem = iov[0].iov_len + iov[1].iov_len;
+ 	int iovcnt = 2;
+ 	ssize_t cnt;
++
++	if (!iov->iov_len) {
++		iov++;
++		iovcnt--;
++	}
+ 	for (;;) {
+ 		cnt = syscall(SYS_writev, f->fd, iov, iovcnt);
+ 		if (cnt == rem) {
+-- 
+cgit v1.2.1
+
