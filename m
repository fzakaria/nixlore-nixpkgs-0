From: "BatteredBunny" <ayes2022@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/21] kdePackages.ffmpegthumbs: add darwin support
Date: Sat, 08 Aug 2026 20:22:30 +0000
Message-ID: <550592.patch.9dc007091216@nixpkgs.nixlore.dev>
In-Reply-To: <550592@nixpkgs.nixlore.dev>
References: <550592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550592/commits/9dc007091216d6fc7a049543d35e8faa8e2e79ce
X-GitHub-Login: BatteredBunny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/gear/ffmpegthumbs/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/kde/gear/ffmpegthumbs/default.nix b/pkgs/kde/gear/ffmpegthumbs/default.nix
index aefd1fffd60f..c602e70360fc 100644
--- a/pkgs/kde/gear/ffmpegthumbs/default.nix
+++ b/pkgs/kde/gear/ffmpegthumbs/default.nix
@@ -2,10 +2,13 @@
   mkKdeDerivation,
   pkg-config,
   ffmpeg,
+  lib,
 }:
 mkKdeDerivation {
   pname = "ffmpegthumbs";
 
   extraNativeBuildInputs = [ pkg-config ];
   extraBuildInputs = [ ffmpeg ];
+
+  meta.platforms = lib.platforms.unix;
 }
