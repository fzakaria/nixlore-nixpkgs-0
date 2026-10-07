From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ibus-engines.libpinyin: 1.16.5 -> 1.16.6
Date: Wed, 07 Oct 2026 15:18:04 +0000
Message-ID: <571364.patch.ee345f3310f9@nixpkgs.nixlore.dev>
In-Reply-To: <571364@nixpkgs.nixlore.dev>
References: <571364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571364/commits/ee345f3310f976b17ca2e6df193d63edc013a50a
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/libpinyin/ibus-libpinyin/compare/1.16.5...v1.16.6

Upstream now prefixes release tags with "v". Drop the opencc 1.4 build
fix, which is included in this release.

Built on x86_64-linux with the existing Lua input.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../ibus-engines/ibus-libpinyin/default.nix      | 16 +++-------------
 1 file changed, 3 insertions(+), 13 deletions(-)

diff --git a/pkgs/tools/inputmethods/ibus-engines/ibus-libpinyin/default.nix b/pkgs/tools/inputmethods/ibus-engines/ibus-libpinyin/default.nix
index 68ec32c5fb7d..49bd1505d569 100644
--- a/pkgs/tools/inputmethods/ibus-engines/ibus-libpinyin/default.nix
+++ b/pkgs/tools/inputmethods/ibus-engines/ibus-libpinyin/default.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch2,
   autoreconfHook,
   gettext,
   gobject-introspection,
@@ -27,24 +26,15 @@ in
 
 stdenv.mkDerivation rec {
   pname = "ibus-libpinyin";
-  version = "1.16.5";
+  version = "1.16.6";
 
   src = fetchFromGitHub {
     owner = "libpinyin";
     repo = "ibus-libpinyin";
-    tag = version;
-    hash = "sha256-3QZHovjzGifWLFVudCnJOwMn/M3Nzfn8CZ1HpQwzUVw=";
+    tag = "v${version}";
+    hash = "sha256-uPYqMtppo+lLq035Tny0zYQA4NkfJ7H5EL0U78iSRAM=";
   };
 
-  patches = [
-    # Drop -std=c++0x, fix build with opencc >= 1.4.0 header files, which require C++17
-    (fetchpatch2 {
-      name = "fix-build-with-opencc-1.4.patch";
-      url = "https://github.com/libpinyin/ibus-libpinyin/commit/42ad7d20b803c10ce6d8921ccff5c6282bb4818c.patch?full_index=1";
-      hash = "sha256-ndAJd+EEyluvjZL1gXM8HbfgEtwQETw0Lu1WAwcou4M=";
-    })
-  ];
-
   nativeBuildInputs = [
     autoreconfHook
     gettext
