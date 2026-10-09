From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ibus-engines.pinyin: use lua 5.5
Date: Fri, 09 Oct 2026 04:01:07 +0000
Message-ID: <571975.patch.c3088d039f37@nixpkgs.nixlore.dev>
In-Reply-To: <571975@nixpkgs.nixlore.dev>
References: <571975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571975/commits/c3088d039f3745a5ab5f4dcda27670b0791976d3
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ibus-engines/ibus-pinyin/default.nix            | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/inputmethods/ibus-engines/ibus-pinyin/default.nix b/pkgs/tools/inputmethods/ibus-engines/ibus-pinyin/default.nix
index 701bfd341e7d..573044646fa4 100644
--- a/pkgs/tools/inputmethods/ibus-engines/ibus-pinyin/default.nix
+++ b/pkgs/tools/inputmethods/ibus-engines/ibus-pinyin/default.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
   autoreconfHook,
   intltool,
   pkg-config,
@@ -10,7 +11,7 @@
   glib,
   gtk3,
   ibus,
-  lua,
+  lua5_5,
   pyzy,
   sqlite,
   nix-update-script,
@@ -27,6 +28,14 @@ stdenv.mkDerivation rec {
     hash = "sha256-8nM/dEjkNhQNv6Ikv4xtRkS3mALDT6OYC1EAKn1zNtI=";
   };
 
+  patches = [
+    # lua 5.5 compat, https://www.lua.org/manual/5.5/manual.html#8.1
+    (fetchpatch {
+      url = "https://github.com/libpinyin/ibus-libpinyin/commit/9264c2fdb731516f803ca66e84c6ec17ab1cfbf7.patch";
+      hash = "sha256-3UufD+4n4yrPOQx5YHPdNURmrup8WDyL7bwJTnq3wOI=";
+    })
+  ];
+
   nativeBuildInputs = [
     autoreconfHook
     intltool
@@ -39,7 +48,7 @@ stdenv.mkDerivation rec {
     glib
     gtk3
     ibus
-    lua
+    lua5_5
     pyzy
     sqlite
   ];
