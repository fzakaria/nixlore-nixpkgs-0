From: "Niklas Korz" <niklas@niklaskorz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/21] zed-editor: build with Rust 1.94
Date: Fri, 29 May 2026 12:55:30 +0000
Message-ID: <525560.patch.0ed5630715e6@nixpkgs.nixlore.dev>
In-Reply-To: <525560@nixpkgs.nixlore.dev>
References: <525560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525560/commits/0ed5630715e66332c024afa86516799af8444180
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Required by recent Zed versions.

Not-cherry-picked-because: master defaults to Rust 1.95
---
 pkgs/by-name/ze/zed-editor/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ze/zed-editor/package.nix b/pkgs/by-name/ze/zed-editor/package.nix
index 7b115422f4f3..20a196349fa7 100644
--- a/pkgs/by-name/ze/zed-editor/package.nix
+++ b/pkgs/by-name/ze/zed-editor/package.nix
@@ -1,6 +1,6 @@
 {
   lib,
-  rustPlatform,
+  rustPackages_1_94,
   fetchFromGitHub,
   cmake,
   copyDesktopItems,
@@ -50,6 +50,7 @@
 assert withGLES -> stdenv.hostPlatform.isLinux;
 
 let
+  inherit (rustPackages_1_94) rustPlatform;
   channel = "stable";
   executableName = "zeditor";
   # Based on vscode.fhs
