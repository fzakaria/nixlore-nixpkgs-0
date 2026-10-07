From: "wt" <wt@qkzy.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] qingjian: enable strictDeps and structuredAttrs in all packages
Date: Wed, 07 Oct 2026 05:45:26 +0000
Message-ID: <571185.patch.595fa4fed17d@nixpkgs.nixlore.dev>
In-Reply-To: <571185@nixpkgs.nixlore.dev>
References: <571185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571185/commits/595fa4fed17d1a889bfe7077486da4b255b16147
X-GitHub-Login: Aozora-Wings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Required by nixpkgs-vet (NPV-164 / NPV-166) for new packages.
---
 pkgs/by-name/fc/fcitx5-qingjian/package.nix | 2 ++
 pkgs/by-name/qi/qingjian-data/package.nix   | 2 ++
 pkgs/by-name/qi/qingjian-server/package.nix | 2 ++
 3 files changed, 6 insertions(+)

diff --git a/pkgs/by-name/fc/fcitx5-qingjian/package.nix b/pkgs/by-name/fc/fcitx5-qingjian/package.nix
index c514b6c49f99..4e8835995f49 100644
--- a/pkgs/by-name/fc/fcitx5-qingjian/package.nix
+++ b/pkgs/by-name/fc/fcitx5-qingjian/package.nix
@@ -14,6 +14,8 @@
 }:
 
 stdenv.mkDerivation rec {
+  strictDeps = true;
+  __structuredAttrs = true;
   pname = "fcitx5-qingjian";
   version = "0.1.5-unstable-2026-09-29";
 
diff --git a/pkgs/by-name/qi/qingjian-data/package.nix b/pkgs/by-name/qi/qingjian-data/package.nix
index 28328d5e938a..57f397263480 100644
--- a/pkgs/by-name/qi/qingjian-data/package.nix
+++ b/pkgs/by-name/qi/qingjian-data/package.nix
@@ -13,6 +13,8 @@
 }:
 
 stdenv.mkDerivation {
+  strictDeps = true;
+  __structuredAttrs = true;
   pname = "qingjian-data";
   version = "3"; # upstream release tag data-v3
 
diff --git a/pkgs/by-name/qi/qingjian-server/package.nix b/pkgs/by-name/qi/qingjian-server/package.nix
index 5583522c2a9d..4a8c9a96b398 100644
--- a/pkgs/by-name/qi/qingjian-server/package.nix
+++ b/pkgs/by-name/qi/qingjian-server/package.nix
@@ -17,6 +17,8 @@
 }:
 
 rustPlatform.buildRustPackage rec {
+  strictDeps = true;
+  __structuredAttrs = true;
   pname = "qingjian-server";
   version = "0.1.5-unstable-2026-09-29";
 
