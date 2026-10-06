From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xournalpp: use Lua 5.5
Date: Tue, 06 Oct 2026 01:58:12 +0000
Message-ID: <570707.patch.342bfe9cce72@nixpkgs.nixlore.dev>
In-Reply-To: <570707@nixpkgs.nixlore.dev>
References: <570707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570707/commits/342bfe9cce724eec555bf11676e8077f666f65ba
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream made its default plugins compatible with Lua 5.5 in 1.3.4.
The packaged 1.3.8 includes those changes, so select Lua 5.5 for its
existing optional plugin dependency.

https://github.com/xournalpp/xournalpp/blob/v1.3.8/CHANGELOG.md#134
https://github.com/xournalpp/xournalpp/pull/7306
https://github.com/xournalpp/xournalpp/blob/v1.3.8/plugins/Example/main.lua

Built on x86_64-linux and confirmed linkage to Lua 5.5.1. An embedded
version assertion passed, and the bundled Example plugin registered its
menu and received both native dialog button results through Lua callbacks.
The isolated GUI check used --disable-audio; the package build was unchanged.

Assisted-by: Codex (GPT-6.1-sol)
---
 pkgs/by-name/xo/xournalpp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xo/xournalpp/package.nix b/pkgs/by-name/xo/xournalpp/package.nix
index 572623c45554..1db08d3f993e 100644
--- a/pkgs/by-name/xo/xournalpp/package.nix
+++ b/pkgs/by-name/xo/xournalpp/package.nix
@@ -25,7 +25,7 @@
   zlib,
   # plugins
   withLua ? true,
-  lua5_3,
+  lua5_5,
   nix-update-script,
 }:
 
@@ -63,7 +63,7 @@ stdenv.mkDerivation (finalAttrs: {
     zlib
   ]
   ++ lib.optional stdenv.hostPlatform.isLinux alsa-lib
-  ++ lib.optional withLua lua5_3;
+  ++ lib.optional withLua lua5_5;
 
   buildFlags = [ "translations" ];
 
