From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] nixos-rebuild-ng: remove test for multiple versions of Nix/Lix
Date: Mon, 01 Dec 2025 13:09:26 +0000
Message-ID: <466809.patch.37715895cac8@nixpkgs.nixlore.dev>
In-Reply-To: <466809@nixpkgs.nixlore.dev>
References: <466809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466809/commits/37715895cac8283a3bafb65a28bfb87fb3f4ba62
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is not necessary anymore since we don't do conditional features based
on Nix version since #433056.
---
 pkgs/by-name/ni/nixos-rebuild-ng/package.nix | 18 ------------------
 1 file changed, 18 deletions(-)

diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/package.nix b/pkgs/by-name/ni/nixos-rebuild-ng/package.nix
index 95d17c3984f7..de9d27242dd7 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/package.nix
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/package.nix
@@ -16,8 +16,6 @@
   withTmpdir ? if stdenv.hostPlatform.isDarwin then "/tmp" else null,
   # passthru.tests
   nixosTests,
-  nixVersions,
-  lixPackageSets,
   nixos-rebuild-ng,
 }:
 let
@@ -102,22 +100,6 @@ python3Packages.buildPythonApplication rec {
         with_reexec = nixos-rebuild-ng.override {
           withReexec = true;
         };
-        with_nix_latest = nixos-rebuild-ng.override {
-          nix = nixVersions.latest;
-        };
-        with_nix_stable = nixos-rebuild-ng.override {
-          nix = nixVersions.stable;
-        };
-        with_nix_2_28 = nixos-rebuild-ng.override {
-          # oldest supported version in nixpkgs
-          nix = nixVersions.nix_2_28;
-        };
-        with_lix_latest = nixos-rebuild-ng.override {
-          nix = lixPackageSets.latest.lix;
-        };
-        with_lix_stable = nixos-rebuild-ng.override {
-          nix = lixPackageSets.stable.lix;
-        };
 
         inherit (nixosTests)
           # FIXME: this test is disabled since it times out in @ofborg
