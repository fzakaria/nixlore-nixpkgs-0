From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openvi: 7.6.31 -> 7.7.32
Date: Fri, 14 Nov 2025 14:05:17 +0000
Message-ID: <461594.patch.1ec3b3ab6690@nixpkgs.nixlore.dev>
In-Reply-To: <461594@nixpkgs.nixlore.dev>
References: <461594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461594/commits/1ec3b3ab669066627eea79456ada92219c08040d
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openvi/package.nix | 23 +++++++++++++++++------
 1 file changed, 17 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/op/openvi/package.nix b/pkgs/by-name/op/openvi/package.nix
index db796fed81cc..cad4277a4777 100644
--- a/pkgs/by-name/op/openvi/package.nix
+++ b/pkgs/by-name/op/openvi/package.nix
@@ -2,24 +2,29 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  pkg-config,
   ncurses,
   perl,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "openvi";
-  version = "7.6.31";
+  version = "7.7.32";
 
   src = fetchFromGitHub {
     owner = "johnsonjh";
     repo = "OpenVi";
-    rev = version;
-    hash = "sha256-RqmulYHQFZmTHQAYgZmB8tAG6mSquNODmssfKB8YqDU=";
+    tag = finalAttrs.version;
+    hash = "sha256-kLULaKEefMpNLANnVdWAZeH+2KY5gEWGce6vJ/R7HAI=";
   };
 
+  nativeBuildInputs = [ pkg-config ];
+
   buildInputs = [
-    ncurses
     perl
+  ]
+  ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
+    ncurses
   ];
 
   makeFlags = [
@@ -30,6 +35,12 @@ stdenv.mkDerivation rec {
     "IUSGR=$(USER)"
   ];
 
+  # Don't include ncurses header, but link against ncurses
+  # openvi requires GNU ncurses symbols, but ncurses headers
+  # is incompatible with macOS wchar.h, resulting in
+  # "error: expected function body after function declarator"
+  env.NIX_LDFLAGS = lib.optionalString stdenv.hostPlatform.isDarwin "-L${lib.getLib ncurses}/lib -lncursesw";
+
   enableParallelBuilding = true;
 
   meta = {
@@ -40,4 +51,4 @@ stdenv.mkDerivation rec {
     maintainers = with lib.maintainers; [ aleksana ];
     mainProgram = "ovi";
   };
-}
+})
