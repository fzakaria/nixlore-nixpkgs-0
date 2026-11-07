From: "RoGreat" <roguegreat@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] amethyst-mod-manager: amethyst_filegraph sqlite
Date: Sat, 07 Nov 2026 04:08:48 +0000
Message-ID: <584263.patch.c43a96d45d87@nixpkgs.nixlore.dev>
In-Reply-To: <584263@nixpkgs.nixlore.dev>
References: <584263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584263/commits/c43a96d45d87221d188ec2650ff824f2a2f2ef36
X-GitHub-Login: RoGreat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build failure using the bundled rusqlite crate
---
 pkgs/by-name/am/amethyst-mod-manager/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/am/amethyst-mod-manager/package.nix b/pkgs/by-name/am/amethyst-mod-manager/package.nix
index ab2bb7954adb..2675fc24d2ce 100644
--- a/pkgs/by-name/am/amethyst-mod-manager/package.nix
+++ b/pkgs/by-name/am/amethyst-mod-manager/package.nix
@@ -17,6 +17,7 @@
   python3Packages,
   qt6,
   rustPlatform,
+  sqlite,
   umu-launcher,
   util-linux,
   versionCheckHook,
@@ -93,6 +94,9 @@ python3Packages.buildPythonApplication (finalAttrs: {
     version = "0.1.0";
     cargoHash = "sha256-PGyUuwwU44/0lHfHEipgi5TxGyXbdDPar/mDqHLFsgM=";
     sourceRoot = "${finalAttrs.src.name}/native/amethyst_filegraph";
+    buildInputs = [
+      sqlite
+    ];
   };
 
   dependencies =
