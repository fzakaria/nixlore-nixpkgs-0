From: "BatteredBunny" <ayes2022@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/11] kdePackages.kwindowsystem: add darwin support
Date: Sun, 09 Aug 2026 16:05:12 +0000
Message-ID: <550837.patch.6deee03d0322@nixpkgs.nixlore.dev>
In-Reply-To: <550837@nixpkgs.nixlore.dev>
References: <550837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550837/commits/6deee03d0322d839bb0fd8fd0bf2fcb754c14299
X-GitHub-Login: BatteredBunny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/frameworks/kwindowsystem/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/kde/frameworks/kwindowsystem/default.nix b/pkgs/kde/frameworks/kwindowsystem/default.nix
index 5ae167b1cc9a..b2c0722f758b 100644
--- a/pkgs/kde/frameworks/kwindowsystem/default.nix
+++ b/pkgs/kde/frameworks/kwindowsystem/default.nix
@@ -4,6 +4,8 @@
   qtdeclarative,
   qtwayland,
   pkg-config,
+  lib,
+  stdenv,
 }:
 mkKdeDerivation {
   pname = "kwindowsystem";
@@ -14,6 +16,8 @@ mkKdeDerivation {
   ];
   extraBuildInputs = [
     qtdeclarative
+  ]
+  ++ lib.filter (lib.meta.availableOn stdenv.hostPlatform) [
     qtwayland
   ];
 }
