From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] sonic-pi: unpin Ruby 3.2
Date: Sun, 12 Oct 2025 16:10:29 +0000
Message-ID: <451385.patch.bf96eaaec9ba@nixpkgs.nixlore.dev>
In-Reply-To: <451385@nixpkgs.nixlore.dev>
References: <451385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451385/commits/bf96eaaec9bae49541aa0bb7c97166c63098c87e
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/sonic-pi/package.nix | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/so/sonic-pi/package.nix b/pkgs/by-name/so/sonic-pi/package.nix
index ecaf08b0c11e..caade728fd53 100644
--- a/pkgs/by-name/so/sonic-pi/package.nix
+++ b/pkgs/by-name/so/sonic-pi/package.nix
@@ -8,12 +8,13 @@
   cmake,
   pkg-config,
   catch2_3,
+  ncurses,
   kdePackages,
   kissfftFloat,
   crossguid,
   reproc,
   platform-folders,
-  ruby_3_2,
+  ruby,
   beamPackages,
   alsa-lib,
   rtmidi,
@@ -31,11 +32,15 @@
   gl3w,
   SDL2,
   fmt,
-}:
+}@args:
 
-# Sonic Pi fails to build with Ruby 3.3.
 let
-  ruby = ruby_3_2;
+  ruby = args.ruby.withPackages (ps: [
+    ps.prime
+    ps.racc
+    ps.rake
+    ps.rexml
+  ]);
 in
 
 stdenv.mkDerivation (finalAttrs: {
@@ -72,6 +77,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
+    ncurses
     kdePackages.qtbase
     kdePackages.qtsvg
     kdePackages.qttools
