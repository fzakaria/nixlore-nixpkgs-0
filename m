From: "Luflosi" <luflosi@luflosi.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rtklib-ex: add wrapGAppsHook3
Date: Wed, 28 Jan 2026 19:11:12 +0000
Message-ID: <484819.patch.d40f3442ae8c@nixpkgs.nixlore.dev>
In-Reply-To: <484819@nixpkgs.nixlore.dev>
References: <484819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484819/commits/d40f3442ae8c77ce473f612b51bfde2bb9c57b7d
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without this, trying to open a file leads to a crash:
```
(rtknavi_qt:2923470): GLib-GIO-ERROR **: 18:22:57.853: Settings schema 'org.gtk.Settings.FileChooser' is not installed
zsh: trace trap (core dumped)  rtknavi_qt
```

This is the same issue as #111368.
---
 pkgs/by-name/rt/rtklib-ex/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/rt/rtklib-ex/package.nix b/pkgs/by-name/rt/rtklib-ex/package.nix
index f996f266b3ea..b978ceb57ba6 100644
--- a/pkgs/by-name/rt/rtklib-ex/package.nix
+++ b/pkgs/by-name/rt/rtklib-ex/package.nix
@@ -7,6 +7,7 @@
   lib,
   fetchFromGitHub,
   qt6,
+  wrapGAppsHook3,
 }:
 
 stdenv.mkDerivation rec {
@@ -26,6 +27,7 @@ stdenv.mkDerivation rec {
     lapack
     qt6.wrapQtAppsHook
     qt6.qttools
+    wrapGAppsHook3
   ];
 
   buildInputs = [
