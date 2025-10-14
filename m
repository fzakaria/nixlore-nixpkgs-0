From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qt6Packages.qtvirtualkeyboard: fix ELF non-determinism
Date: Tue, 14 Oct 2025 18:54:06 +0000
Message-ID: <452028.patch.e697635c9429@nixpkgs.nixlore.dev>
In-Reply-To: <452028@nixpkgs.nixlore.dev>
References: <452028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452028/commits/e697635c9429e4e2ca84c951fabe255da8e57853
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/qt-6/modules/qtvirtualkeyboard.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/libraries/qt-6/modules/qtvirtualkeyboard.nix b/pkgs/development/libraries/qt-6/modules/qtvirtualkeyboard.nix
index 4c9f449f5a19..c248c4826541 100644
--- a/pkgs/development/libraries/qt-6/modules/qtvirtualkeyboard.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtvirtualkeyboard.nix
@@ -5,6 +5,8 @@
   qtsvg,
   hunspell,
   pkg-config,
+  lib,
+  stdenv,
 }:
 
 qtModule {
@@ -16,4 +18,6 @@ qtModule {
     hunspell
   ];
   nativeBuildInputs = [ pkg-config ];
+
+  NIX_CFLAGS_LINK = lib.optionalString stdenv.hostPlatform.isLinux "-Wl,--build-id=none";
 }
