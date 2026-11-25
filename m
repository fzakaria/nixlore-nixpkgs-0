From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] simh: 3.11-1 -> 3.12-2
Date: Wed, 25 Nov 2026 03:43:43 +0000
Message-ID: <592803.patch.661a74c5b59a@nixpkgs.nixlore.dev>
In-Reply-To: <592803@nixpkgs.nixlore.dev>
References: <592803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592803/commits/661a74c5b59ae4c5adc23b8789e593b0a5154e88
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code
---
 pkgs/by-name/si/simh/package.nix | 22 +++++++++++++---------
 1 file changed, 13 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/si/simh/package.nix b/pkgs/by-name/si/simh/package.nix
index a8fddb89d9da..9dae6580c41d 100644
--- a/pkgs/by-name/si/simh/package.nix
+++ b/pkgs/by-name/si/simh/package.nix
@@ -9,15 +9,15 @@
   pcre2,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "simh";
-  version = "3.11-1";
+  version = "3.12-2";
 
   src = fetchFromGitHub {
     owner = "simh";
     repo = "simh";
-    rev = "v${version}";
-    sha256 = "sha256-65+YfOWpVXPeT64TZcSaWJY+ODQ0q/pwF9jb8xGdpIs=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-s8Hx8DKu/wDS9efL/722LQHIJrKSqNs+G4EYegLDp+s=";
   };
 
   buildInputs = [
@@ -35,10 +35,14 @@ stdenv.mkDerivation rec {
   #    https://github.com/simh/simh/issues/794
   env.NIX_CFLAGS_COMPILE = toString [ "-fcommon" ];
 
+  env.NIX_LDFLAGS = toString [
+    "-lm"
+    "-lpcap"
+  ];
+
   makeFlags = [
     "GCC=${stdenv.cc.targetPrefix}cc"
     "CC_STD=-std=c99"
-    "LDFLAGS=-lm"
   ];
 
   preInstall = ''
@@ -49,7 +53,7 @@ stdenv.mkDerivation rec {
   installPhase = ''
     runHook preInstall
     for i in BIN/*; do
-      install -D $i ${placeholder "out"}/bin
+      [ -f "$i" ] && install -D $i ${placeholder "out"}/bin
     done
     for i in VAX/*bin; do
       install -D $i ${placeholder "out"}/share/simh
@@ -71,9 +75,9 @@ stdenv.mkDerivation rec {
       simulators and to publish them as freeware on the Internet, with freely
       available copies of significant or representative software.
     '';
-    license = with lib.licenses; mit;
+    license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ kamadorueda ];
-    platforms = with lib.platforms; unix;
+    platforms = lib.platforms.unix;
   };
-}
+})
 # TODO: install documentation
