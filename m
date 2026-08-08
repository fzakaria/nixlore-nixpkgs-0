From: "BatteredBunny" <ayes2022@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/21] kdePackages.kwindowsystem: add darwin support
Date: Sat, 08 Aug 2026 20:22:29 +0000
Message-ID: <550592.patch.de18334893d9@nixpkgs.nixlore.dev>
In-Reply-To: <550592@nixpkgs.nixlore.dev>
References: <550592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550592/commits/de18334893d967836512529f70e35bd50a50c8a6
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
