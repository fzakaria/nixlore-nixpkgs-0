From: "BatteredBunny" <ayes2022@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/21] kdePackages.kio: add darwin support
Date: Sat, 08 Aug 2026 20:22:27 +0000
Message-ID: <550592.patch.3941dea5658d@nixpkgs.nixlore.dev>
In-Reply-To: <550592@nixpkgs.nixlore.dev>
References: <550592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550592/commits/3941dea5658d6f623e3cf9243779716c43e07d39
X-GitHub-Login: BatteredBunny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/frameworks/kio/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/kde/frameworks/kio/default.nix b/pkgs/kde/frameworks/kio/default.nix
index f2ee6fb684e3..49bcd3b83462 100644
--- a/pkgs/kde/frameworks/kio/default.nix
+++ b/pkgs/kde/frameworks/kio/default.nix
@@ -5,6 +5,8 @@
   kauth,
   acl,
   attr,
+  lib,
+  stdenv,
 }:
 mkKdeDerivation {
   pname = "kio";
@@ -18,6 +20,8 @@ mkKdeDerivation {
     qt5compat
     qttools
     kauth
+  ]
+  ++ lib.filter (lib.meta.availableOn stdenv.hostPlatform) [
     acl
     attr
   ];
