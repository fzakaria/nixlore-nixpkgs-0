From: =?utf-8?q?Maciej_Kr=C3=BCger?= <mkg20001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libuv: fix kqueue assertion crash on Darwin
Date: Sun, 24 May 2026 16:45:34 +0000
Message-ID: <523677.patch.991253a00f3b@nixpkgs.nixlore.dev>
In-Reply-To: <523677@nixpkgs.nixlore.dev>
References: <523677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523677/commits/991253a00f3b46c4267ab998f048670939e99116
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libuv's kqueue poller (`uv__io_poll` in `kqueue.c`) asserts that when
`kevent()` returns -1, `errno` must be `EINTR`. However, `kevent()` can
also return `EBADF` when a file descriptor is closed while still in the
kqueue changelist, or `ENOENT` when removed between changelist submit
and the kevent call.

This surfaces as an `Abort trap: 6` (SIGABRT) on Darwin when running
pnpm in the Nix build sandbox with Node.js 24.15.0+, due to changes in
ArrayBuffer transfer semantics that alter FD lifecycle timing.

The fix relaxes the assertion to accept EBADF and ENOENT in addition to
EINTR, all of which are transient conditions that the existing retry
logic already handles correctly.

Reproducer: `pnpm install --force` with 1400+ packages in nix sandbox.
Upstream: https://github.com/libuv/libuv/issues/976

Assisted-By: Claude Opus 4.6 (1M context) <noreply@anthropic.com>
---
 .../li/libuv/kqueue-kevent-ebadf.patch        | 22 +++++++++++++++++++
 pkgs/by-name/li/libuv/package.nix             |  8 +++++++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/by-name/li/libuv/kqueue-kevent-ebadf.patch

diff --git a/pkgs/by-name/li/libuv/kqueue-kevent-ebadf.patch b/pkgs/by-name/li/libuv/kqueue-kevent-ebadf.patch
new file mode 100644
index 000000000000..7f3c6669a45c
--- /dev/null
+++ b/pkgs/by-name/li/libuv/kqueue-kevent-ebadf.patch
@@ -0,0 +1,22 @@
+diff --git a/src/unix/kqueue.c b/src/unix/kqueue.c
+index 27d2881..3a4e9f6 100644
+--- a/src/unix/kqueue.c
++++ b/src/unix/kqueue.c
+@@ -275,9 +275,14 @@ void uv__io_poll(uv_loop_t* loop, int timeout) {
+                   timeout == -1 ? NULL : &spec);
+     uv__io_poll_check(loop, pset);
+
+-    if (nfds == -1)
+-      assert(errno == EINTR);
+-    else if (nfds == 0)
++    if (nfds == -1) {
++      /* kevent() can fail with EINTR (signal), EBADF (closed fd still in
++       * changelist), or ENOENT (fd removed between changelist submit and
++       * kevent call). All are transient; treat them the same as EINTR
++       * and retry after updating the timeout.
++       */
++      assert(errno == EINTR || errno == EBADF || errno == ENOENT);
++    } else if (nfds == 0)
+       /* Unlimited timeout should only return with events or signal. */
+       assert(timeout != -1);
+
diff --git a/pkgs/by-name/li/libuv/package.nix b/pkgs/by-name/li/libuv/package.nix
index 187b1ed148c7..114b23728b01 100644
--- a/pkgs/by-name/li/libuv/package.nix
+++ b/pkgs/by-name/li/libuv/package.nix
@@ -39,6 +39,14 @@ stdenv.mkDerivation (finalAttrs: {
     "dev"
   ];
 
+  patches = lib.optionals stdenv.hostPlatform.isDarwin [
+    # libuv's kqueue poller asserts errno == EINTR after kevent() fails,
+    # but kevent() can also return EBADF or ENOENT when a file descriptor
+    # is closed while still in the changelist. This happens with pnpm/Node.js
+    # in the nix build sandbox. https://github.com/libuv/libuv/issues/976
+    ./kqueue-kevent-ebadf.patch
+  ];
+
   postPatch =
     let
       toDisable = [
