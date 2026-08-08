From: "BatteredBunny" <ayes2022@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/21] kdePackages.libkexiv2: add darwin support
Date: Sat, 08 Aug 2026 20:22:33 +0000
Message-ID: <550592.patch.24b586a1799a@nixpkgs.nixlore.dev>
In-Reply-To: <550592@nixpkgs.nixlore.dev>
References: <550592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550592/commits/24b586a1799a81fdb5eb2a99fb00dd7c8af63152
X-GitHub-Login: BatteredBunny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/frameworks/karchive/default.nix | 2 --
 pkgs/kde/gear/libkexiv2/default.nix      | 3 +++
 2 files changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/kde/frameworks/karchive/default.nix b/pkgs/kde/frameworks/karchive/default.nix
index 140399b17715..9bea05e445f4 100644
--- a/pkgs/kde/frameworks/karchive/default.nix
+++ b/pkgs/kde/frameworks/karchive/default.nix
@@ -14,8 +14,6 @@ mkKdeDerivation {
   ];
   extraBuildInputs = [
     xz
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
     bzip2
   ];
 }
diff --git a/pkgs/kde/gear/libkexiv2/default.nix b/pkgs/kde/gear/libkexiv2/default.nix
index c6d1d034e5da..79b3a95cbfda 100644
--- a/pkgs/kde/gear/libkexiv2/default.nix
+++ b/pkgs/kde/gear/libkexiv2/default.nix
@@ -3,6 +3,7 @@
   qt5compat,
   pkg-config,
   exiv2,
+  lib,
 }:
 mkKdeDerivation {
   pname = "libkexiv2";
@@ -12,4 +13,6 @@ mkKdeDerivation {
     exiv2
   ];
   extraNativeBuildInputs = [ pkg-config ];
+
+  meta.platforms = lib.platforms.unix;
 }
