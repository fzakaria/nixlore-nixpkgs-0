From: "gusjengis" <anthony.j.green@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/12] trying to specify a cargo version so this will build
Date: Tue, 13 Jan 2026 23:23:39 +0000
Message-ID: <479859.patch.e988fce34fa5@nixpkgs.nixlore.dev>
In-Reply-To: <479859@nixpkgs.nixlore.dev>
References: <479859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479859/commits/e988fce34fa5baa573ff70446dbd46f0703e18b0
X-GitHub-Login: gusjengis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hyprlog/package.nix | 30 ++++++++++++++++++++++++++---
 1 file changed, 27 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/hy/hyprlog/package.nix b/pkgs/by-name/hy/hyprlog/package.nix
index 3f567a8ed5c0..2b3cb2cb89dd 100644
--- a/pkgs/by-name/hy/hyprlog/package.nix
+++ b/pkgs/by-name/hy/hyprlog/package.nix
@@ -1,10 +1,35 @@
 {
   lib,
-  rustPlatform,
+  stdenv,
+  fetchFromGitHub,
   fetchFromGitHub,
+  rustPlatform,
+  ...
 }:
 
-rustPlatform.buildRustPackage rec {
+let
+  rustOverlaySrc = fetchFromGitHub {
+    owner = "oxalica";
+    repo = "rust-overlay";
+    rev = "master";
+    hash = lib.fakeHash;
+  };
+
+  rustOverlay = import rustOverlaySrc;
+
+  pkgsWithRust = import <nixpkgs> {
+    system = stdenv.hostPlatform.system;
+    overlays = [ rustOverlay ];
+  };
+
+  toolchain = pkgsWithRust.rust-bin.stable."1.92.0".default;
+
+  rustPlatformPinned = pkgsWithRust.makeRustPlatform {
+    cargo = toolchain;
+    rustc = toolchain;
+  };
+in
+rustPlatformPinned.buildRustPackage rec {
   pname = "hyprlog";
   version = "0.1.0";
 
@@ -23,7 +48,6 @@ rustPlatform.buildRustPackage rec {
     description = "Hyprland focus/activity logger";
     homepage = "https://github.com/gusjengis/hyprlog";
     license = licenses.mit;
-    maintainers = [ maintainers.gusjengis ];
     mainProgram = "hyprlog";
     platforms = platforms.linux;
   };
