From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdePackages.extra-cmake-modules: support all platforms
Date: Mon, 11 May 2026 09:29:19 +0000
Message-ID: <518987.patch.a5abc637e791@nixpkgs.nixlore.dev>
In-Reply-To: <518987@nixpkgs.nixlore.dev>
References: <518987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518987/commits/a5abc637e791e6fb0c1e385b9251d48e32539495
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ECM is a pure CMake macro collection. The KF5-era package had
platforms.all; restore it so non-KDE consumers like turbo-unwrapped
keep evaluating on Darwin.
---
 pkgs/kde/frameworks/extra-cmake-modules/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/kde/frameworks/extra-cmake-modules/default.nix b/pkgs/kde/frameworks/extra-cmake-modules/default.nix
index 573c3be94233..e76bd3a6958a 100644
--- a/pkgs/kde/frameworks/extra-cmake-modules/default.nix
+++ b/pkgs/kde/frameworks/extra-cmake-modules/default.nix
@@ -1,4 +1,5 @@
 {
+  lib,
   mkKdeDerivation,
   python3,
 }:
@@ -18,4 +19,7 @@ mkKdeDerivation {
   ];
 
   setupHook = ./ecm-hook.sh;
+
+  # Pure CMake macros, also used by non-KDE packages on all platforms.
+  meta.platforms = lib.platforms.all;
 }
