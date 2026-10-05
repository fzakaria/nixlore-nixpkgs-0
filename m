From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wireplumber: use Lua 5.5
Date: Mon, 05 Oct 2026 14:15:46 +0000
Message-ID: <570527.patch.b030ccb24704@nixpkgs.nixlore.dev>
In-Reply-To: <570527@nixpkgs.nixlore.dev>
References: <570527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570527/commits/b030ccb2470446a4bda0b96bc192808ac963ffd3
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

WirePlumber added Lua 5.5 support in 0.5.14 and updated its bundled Lua
subproject to 5.5.0. The packaged 0.5.18 release already includes that
support, so select Lua 5.5 for the system-lua build instead of 5.4.

https://gitlab.freedesktop.org/pipewire/wireplumber/-/blob/0.5.18/NEWS.rst#L260

Assisted-by: Codex (GPT-6.1-sol)
---
 pkgs/by-name/wi/wireplumber/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wi/wireplumber/package.nix b/pkgs/by-name/wi/wireplumber/package.nix
index 9ec266988f5f..e358aa4cd895 100644
--- a/pkgs/by-name/wi/wireplumber/package.nix
+++ b/pkgs/by-name/wi/wireplumber/package.nix
@@ -16,7 +16,7 @@
   # runtime deps
   glib,
   systemdLibs,
-  lua5_4,
+  lua5_5,
   pipewire,
   # options
   enableDocs ? true,
@@ -73,7 +73,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     glib
     systemdLibs
-    lua5_4
+    lua5_5
     pipewire
   ];
 
