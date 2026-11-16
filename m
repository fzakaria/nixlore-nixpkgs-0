From: "Yureka" <yuka@yuka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libuv: disable pipe_write_cancel_ipc test
Date: Mon, 16 Nov 2026 10:02:44 +0000
Message-ID: <588949.patch.af0f0f0e9b38@nixpkgs.nixlore.dev>
In-Reply-To: <588949@nixpkgs.nixlore.dev>
References: <588949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588949/commits/af0f0f0e9b3804b5f2f9c800f54a9ce888c5592a
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The test fails depending on the buffer sizes. Disable the test while a
proper fix is still being developed:
https://github.com/libuv/libuv/pull/5395
---
 pkgs/by-name/li/libuv/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/li/libuv/package.nix b/pkgs/by-name/li/libuv/package.nix
index d8bc57b626cb..13b9e47ea723 100644
--- a/pkgs/by-name/li/libuv/package.nix
+++ b/pkgs/by-name/li/libuv/package.nix
@@ -66,6 +66,10 @@ stdenv.mkDerivation (finalAttrs: {
         "tcp_bind_error_addrinuse_listen"
         # https://github.com/libuv/libuv/pull/4075#issuecomment-1935572237
         "thread_priority"
+
+        # Fails with larger values of net.core.{r,w}mem
+        # https://github.com/libuv/libuv/pull/5395
+        "pipe_write_cancel_ipc"
       ]
       ++ lib.optionals stdenv.hostPlatform.isDarwin [
         # Sometimes: timeout (no output), failed uv_listen. Someone
