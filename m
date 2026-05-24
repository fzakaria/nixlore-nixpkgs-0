From: =?utf-8?q?Maciej_Kr=C3=BCger?= <mkg20001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 85/85] nodejs{22,24}: fix libuv kqueue assertion crash on Darwin
Date: Sun, 24 May 2026 16:41:44 +0000
Message-ID: <523674.patch.0d3551c9dae4@nixpkgs.nixlore.dev>
In-Reply-To: <523674@nixpkgs.nixlore.dev>
References: <523674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523674/commits/0d3551c9dae48e7b91cadff5d6f32e0454e8b3e3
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
 .../web/nodejs/kqueue-kevent-ebadf.patch      | 20 +++++++++++++++++++
 pkgs/development/web/nodejs/v22.nix           |  7 +++++++
 pkgs/development/web/nodejs/v24.nix           |  7 +++++++
 3 files changed, 34 insertions(+)
 create mode 100644 pkgs/development/web/nodejs/kqueue-kevent-ebadf.patch

diff --git a/pkgs/development/web/nodejs/kqueue-kevent-ebadf.patch b/pkgs/development/web/nodejs/kqueue-kevent-ebadf.patch
new file mode 100644
index 000000000000..88cfe6992e10
--- /dev/null
+++ b/pkgs/development/web/nodejs/kqueue-kevent-ebadf.patch
@@ -0,0 +1,20 @@
+--- a/deps/uv/src/unix/kqueue.c
++++ b/deps/uv/src/unix/kqueue.c
+@@ -290,9 +290,14 @@
+                   ARRAY_SIZE(events),
+                   timeout == -1 ? NULL : &spec);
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
diff --git a/pkgs/development/web/nodejs/v22.nix b/pkgs/development/web/nodejs/v22.nix
index b7974e9c030a..3cf72a7e2a9f 100644
--- a/pkgs/development/web/nodejs/v22.nix
+++ b/pkgs/development/web/nodejs/v22.nix
@@ -50,6 +50,13 @@ buildNodejs {
         hash = "sha256-hSTLljmVzYmc3WAVeRq9EPYluXGXFeWVXkykufGQPVw=";
       })
     ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      # libuv's kqueue poller asserts errno == EINTR after kevent() fails,
+      # but kevent() can also return EBADF or ENOENT when a file descriptor
+      # is closed while still in the changelist. This happens with pnpm in
+      # the nix build sandbox. https://github.com/libuv/libuv/issues/976
+      ./kqueue-kevent-ebadf.patch
+    ]
     ++ gypPatches
     ++ [
       ./configure-armv6-vfpv2.patch
diff --git a/pkgs/development/web/nodejs/v24.nix b/pkgs/development/web/nodejs/v24.nix
index f4734c39de7a..a9cd9fd07fc5 100644
--- a/pkgs/development/web/nodejs/v24.nix
+++ b/pkgs/development/web/nodejs/v24.nix
@@ -69,6 +69,13 @@ buildNodejs {
         includes = [ "src/*" ];
       })
     ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      # libuv's kqueue poller asserts errno == EINTR after kevent() fails,
+      # but kevent() can also return EBADF or ENOENT when a file descriptor
+      # is closed while still in the changelist. This happens with pnpm in
+      # the nix build sandbox. https://github.com/libuv/libuv/issues/976
+      ./kqueue-kevent-ebadf.patch
+    ]
     ++ gypPatches
     ++ lib.optionals (!stdenv.buildPlatform.isDarwin) [
       # test-icu-env is failing without the reverts
