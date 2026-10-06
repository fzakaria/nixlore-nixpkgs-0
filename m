From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vtm: use Lua 5.5
Date: Tue, 06 Oct 2026 01:58:09 +0000
Message-ID: <570706.patch.3258cea84c00@nixpkgs.nixlore.dev>
In-Reply-To: <570706@nixpkgs.nixlore.dev>
References: <570706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570706/commits/3258cea84c00d7ad2ad2c1997e7045db4ebb3495
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The pinned upstream CMake build already uses Lua 5.5.0 on its vendored
path and accepts system Lua versions from 5.4 onward. Select Lua 5.5
for the existing unvendored Nix build as well.

https://github.com/directvt/vtm/blob/v2026.09.29/CMakeLists.txt#L42-L100
https://github.com/directvt/vtm/blob/v2026.09.29/doc/command-line-options.md#scripting

Built on x86_64-linux and confirmed linkage to Lua 5.5.1. Live session
scripting passed an embedded version assertion and native log call;
a terminal key callback also invoked native terminal.Print successfully.

Assisted-by: Codex (GPT-6.1-sol)
---
 pkgs/by-name/vt/vtm/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vt/vtm/package.nix b/pkgs/by-name/vt/vtm/package.nix
index 0d5505154fc6..4fe02b7e5a02 100644
--- a/pkgs/by-name/vt/vtm/package.nix
+++ b/pkgs/by-name/vt/vtm/package.nix
@@ -5,7 +5,7 @@
   cmake,
   freetype,
   harfbuzz,
-  lua5_4,
+  lua5_5,
   lunasvg,
   plutovg,
   stb,
@@ -29,7 +29,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     freetype
     harfbuzz
-    lua5_4
+    lua5_5
     lunasvg
     plutovg
     stb
