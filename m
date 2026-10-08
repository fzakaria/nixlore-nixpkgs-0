From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 045/100] libuv: skip sizeof test on 32-bit
Date: Thu, 08 Oct 2026 18:10:02 +0000
Message-ID: <571813.patch.a274559541a4@nixpkgs.nixlore.dev>
In-Reply-To: <571813@nixpkgs.nixlore.dev>
References: <571813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571813/commits/a274559541a452dea5e8570f97afa2524d623ee5
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We need to switch to 64-bit time on 32-bit targets eventually,
but not this close to a release.
---
 pkgs/by-name/li/libuv/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libuv/package.nix b/pkgs/by-name/li/libuv/package.nix
index d35e64ead13e..d1c92822e48b 100644
--- a/pkgs/by-name/li/libuv/package.nix
+++ b/pkgs/by-name/li/libuv/package.nix
@@ -133,11 +133,12 @@ stdenv.mkDerivation (finalAttrs: {
         # Aborts (SIGABRT, exit 134)
         "poll_nested_epoll"
       ]
-      ++ lib.optionals stdenv.hostPlatform.isMusl [
+      ++ lib.optionals (stdenv.hostPlatform.isMusl || stdenv.hostPlatform.is32bit) [
         # The expected struct sizes for Linux are recorded against glibc.
         # uv_getnameinfo_t embeds char host[NI_MAXHOST], which is 1025 on
         # glibc but 255 on musl, and musl's pthread types differ in size
         # from glibc's on some architectures (e.g. aarch64).
+        # On 32-bit we also still use 32-bit time/offset.
         "sizeof"
       ]
       ++ lib.optionals stdenv.hostPlatform.isFreeBSD [
