From: =?utf-8?q?Francis_Gagn=C3=A9?= <fragag1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libsForQt5.kcmutils: unsplit bin output
Date: Sun, 01 Mar 2026 19:56:11 +0000
Message-ID: <495596.patch.1f03cb91d531@nixpkgs.nixlore.dev>
In-Reply-To: <495596@nixpkgs.nixlore.dev>
References: <495596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495596/commits/1f03cb91d53143d810fa2afde097a837b46d9b0b
X-GitHub-Login: FraGag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Inspired by a14618e475d12e513d70cf12aaee2579cc3d1540, which did the same
for libsForQt5.kconfig.
---
 pkgs/development/libraries/kde-frameworks/kcmutils.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/libraries/kde-frameworks/kcmutils.nix b/pkgs/development/libraries/kde-frameworks/kcmutils.nix
index a41aa450cf46..22d5df058af2 100644
--- a/pkgs/development/libraries/kde-frameworks/kcmutils.nix
+++ b/pkgs/development/libraries/kde-frameworks/kcmutils.nix
@@ -15,6 +15,10 @@
 
 mkDerivation {
   pname = "kcmutils";
+  outputs = [
+    "out"
+    "dev"
+  ];
   nativeBuildInputs = [ extra-cmake-modules ];
   buildInputs = [
     kcoreaddons
