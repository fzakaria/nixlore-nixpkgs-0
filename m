From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/31] bink-player: switch to `_7zz` and auto unpack
Date: Mon, 20 Apr 2026 18:54:17 +0000
Message-ID: <511832.patch.9e6bde3ae8fe@nixpkgs.nixlore.dev>
In-Reply-To: <511832@nixpkgs.nixlore.dev>
References: <511832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511832/commits/9e6bde3ae8fee524513193243234d37f6739ea98
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/bink-player/package.nix | 14 +++++---------
 1 file changed, 5 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/bi/bink-player/package.nix b/pkgs/by-name/bi/bink-player/package.nix
index 2a9cbb51f03a..82b141cfdfaf 100644
--- a/pkgs/by-name/bi/bink-player/package.nix
+++ b/pkgs/by-name/bi/bink-player/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchurl,
   autoPatchelfHook,
-  p7zip,
+  _7zz,
   libGL,
   libx11,
 }:
@@ -17,17 +17,13 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-A3IDQtdYlIcU2U8uieQI6xe1SvW4BqH+5ZwPYJxr83M=";
   };
 
-  unpackPhase = ''
-    runHook preUnpack
-
-    7z x $src
-
-    runHook postUnpack
-  '';
+  # Work around the "unpacker appears to have produced no directories"
+  # case that happens when the archive doesn't have a subdirectory.
+  sourceRoot = ".";
 
   nativeBuildInputs = [
     autoPatchelfHook
-    p7zip
+    _7zz
   ];
 
   buildInputs = [
