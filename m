From: "Alexander Ratajczak" <a4blue@hotmail.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] stash: fix broken go build by switching to version 1.26
Date: Tue, 10 Nov 2026 21:34:44 +0000
Message-ID: <586418.patch.4ed933669fcc@nixpkgs.nixlore.dev>
In-Reply-To: <586418@nixpkgs.nixlore.dev>
References: <586418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586418/commits/4ed933669fcc602d1ec1dc52bacf9ab07d6adaee
X-GitHub-Login: a4blue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stash/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/st/stash/package.nix b/pkgs/by-name/st/stash/package.nix
index b0313ee085d4..830eecd51518 100644
--- a/pkgs/by-name/st/stash/package.nix
+++ b/pkgs/by-name/st/stash/package.nix
@@ -1,5 +1,5 @@
 {
-  buildGoModule,
+  buildGo126Module,
   fetchFromGitHub,
   fetchPnpmDeps,
   lib,
@@ -10,7 +10,9 @@
   stdenvNoCC,
   testers,
 }:
-buildGoModule (finalAttrs: {
+# Stash build currently fails for Go 1.27
+# https://github.com/stashapp/stash/issues/7342
+buildGo126Module (finalAttrs: {
   pname = "stash";
   version = "0.31.1";
   appDate = "2026-04-13 01:48:00";
