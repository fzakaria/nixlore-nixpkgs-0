From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nihstro: 0-unstable-2024-05-05 -> 0-unstable-2026-03-18
Date: Mon, 30 Nov 2026 21:33:56 +0000
Message-ID: <595808.patch.e7e3bf710f32@nixpkgs.nixlore.dev>
In-Reply-To: <595808@nixpkgs.nixlore.dev>
References: <595808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595808/commits/e7e3bf710f32f8e87eb367efcf0072f9aa07bf3d
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/ni/nihstro/package.nix | 14 +++-----------
 1 file changed, 3 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/ni/nihstro/package.nix b/pkgs/by-name/ni/nihstro/package.nix
index a30581bf9322..730e59cde991 100644
--- a/pkgs/by-name/ni/nihstro/package.nix
+++ b/pkgs/by-name/ni/nihstro/package.nix
@@ -10,23 +10,15 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "nihstro";
-  version = "0-unstable-2024-05-05";
+  version = "0-unstable-2026-03-18";
 
   src = fetchFromGitHub {
     owner = "neobrain";
     repo = "nihstro";
-    rev = "f4d8659decbfe5d234f04134b5002b82dc515a44";
-    hash = "sha256-ZHgWyZFW7t2VTibH7WeuU8+I12bb95I9NcHI5s4U3VU=";
+    rev = "a969b1a6849b02679a1858847ba18bedd3a19d44";
+    hash = "sha256-y593WuWXlc3lCZdxOYLscxHlW/wf7Z2yIpaKHLy40Ac=";
   };
 
-  postPatch = ''
-    # CMake 2.6 is deprecated and is no longer supported by CMake > 4
-    # inline of https://github.com/neobrain/nihstro/pull/71
-    substituteInPlace CMakeLists.txt \
-      --replace-fail "cmake_minimum_required(VERSION 2.6)" \
-        "cmake_minimum_required(VERSION 3.5)"
-  '';
-
   strictDeps = true;
 
   nativeBuildInputs = [
