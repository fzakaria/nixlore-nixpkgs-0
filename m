From: "huantian" <davidtianli@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] scarab: add versionCheckHook
Date: Sun, 11 Jan 2026 20:00:26 +0000
Message-ID: <479125.patch.e8cec5ba03e7@nixpkgs.nixlore.dev>
In-Reply-To: <479125@nixpkgs.nixlore.dev>
References: <479125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479125/commits/e8cec5ba03e7157d37a10dfbd513a8e90787aa10
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 14fcc7b57d9c885fde372583536894bd229fa479)
---
 pkgs/by-name/sc/scarab/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/sc/scarab/package.nix b/pkgs/by-name/sc/scarab/package.nix
index 795e906f1b22..e8e36467b796 100644
--- a/pkgs/by-name/sc/scarab/package.nix
+++ b/pkgs/by-name/sc/scarab/package.nix
@@ -7,6 +7,7 @@
   bc,
   copyDesktopItems,
   icoutils,
+  versionCheckHook,
   makeDesktopItem,
 }:
 
@@ -46,6 +47,9 @@ buildDotnetModule rec {
 
   doCheck = true;
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
   postFixup = ''
     # Icons for the desktop file
     icotool -x $src/Scarab/Assets/omegamaggotprime.ico
