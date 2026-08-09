From: "BatteredBunny" <ayes2022@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/11] kdePackages.kguiaddons: add darwin support
Date: Sun, 09 Aug 2026 16:05:10 +0000
Message-ID: <550837.patch.358c170949e2@nixpkgs.nixlore.dev>
In-Reply-To: <550837@nixpkgs.nixlore.dev>
References: <550837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550837/commits/358c170949e2df7eb8e823efa4b969f1e08ec4ab
X-GitHub-Login: BatteredBunny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/frameworks/kguiaddons/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/kde/frameworks/kguiaddons/default.nix b/pkgs/kde/frameworks/kguiaddons/default.nix
index 10087e2f46d6..d3399cbcbd05 100644
--- a/pkgs/kde/frameworks/kguiaddons/default.nix
+++ b/pkgs/kde/frameworks/kguiaddons/default.nix
@@ -2,6 +2,8 @@
   mkKdeDerivation,
   qtwayland,
   pkg-config,
+  lib,
+  stdenv,
 }:
 mkKdeDerivation {
   pname = "kguiaddons";
@@ -9,6 +11,9 @@ mkKdeDerivation {
   hasPythonBindings = true;
 
   extraNativeBuildInputs = [ pkg-config ];
-  extraBuildInputs = [ qtwayland ];
+  extraBuildInputs = lib.filter (lib.meta.availableOn stdenv.hostPlatform) [
+    qtwayland
+  ];
+
   meta.mainProgram = "kde-geo-uri-handler";
 }
