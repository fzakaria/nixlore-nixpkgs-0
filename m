From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wireshark: use Lua 5.5
Date: Mon, 05 Oct 2026 14:15:56 +0000
Message-ID: <570528.patch.5830ffa5dcd9@nixpkgs.nixlore.dev>
In-Reply-To: <570528@nixpkgs.nixlore.dev>
References: <570528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570528/commits/5830ffa5dcd9f517fe8cfc7b42f39296746d69d0
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wireshark 4.6.9 explicitly discovers Lua 5.5 and adapts its Lua bindings
to the changed allocator API and reference-table bookkeeping. Select
Lua 5.5 for both the graphical and command-line variants instead of 5.4.

Upstream documents Lua 5.5 discovery support in its FindLua module:
https://gitlab.com/wireshark/wireshark/-/blob/v4.6.9/cmake/modules/FindLua.cmake#L19

The corresponding binding support is included in the same release:
https://gitlab.com/wireshark/wireshark/-/blob/v4.6.9/epan/wslua/init_wslua.c
https://gitlab.com/wireshark/wireshark/-/blob/v4.6.9/epan/wslua/wslua_proto.c

Assisted-by: Codex (GPT-6.1-sol)
---
 pkgs/by-name/wi/wireshark/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wi/wireshark/package.nix b/pkgs/by-name/wi/wireshark/package.nix
index 09509eb4e535..4aee2628e423 100644
--- a/pkgs/by-name/wi/wireshark/package.nix
+++ b/pkgs/by-name/wi/wireshark/package.nix
@@ -27,7 +27,7 @@
   libsmi,
   libssh,
   libxml2,
-  lua5_4,
+  lua5_5,
   lz4,
   makeWrapper,
   minizip,
@@ -116,7 +116,7 @@ stdenv.mkDerivation (finalAttrs: {
     libsmi
     libssh
     libxml2
-    lua5_4
+    lua5_5
     lz4
     minizip
     nghttp2
