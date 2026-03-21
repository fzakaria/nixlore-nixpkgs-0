From: =?utf-8?q?Stanis=C5=82aw_Pitucha?= <git@viraptor.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] element-desktop: fix darwin build
Date: Sat, 21 Mar 2026 00:01:19 +0000
Message-ID: <501797.patch.bf259ea370b1@nixpkgs.nixlore.dev>
In-Reply-To: <501797@nixpkgs.nixlore.dev>
References: <501797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501797/commits/bf259ea370b19600ef0b361c4af58cc829abf1c6
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/el/element-desktop/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/el/element-desktop/package.nix b/pkgs/by-name/el/element-desktop/package.nix
index 453b13c768f4..d62ac5ad5a1b 100644
--- a/pkgs/by-name/el/element-desktop/package.nix
+++ b/pkgs/by-name/el/element-desktop/package.nix
@@ -18,6 +18,7 @@
   asar,
   copyDesktopItems,
   darwin,
+  actool,
 }:
 
 let
@@ -58,6 +59,7 @@ stdenv.mkDerivation (
     ]
     ++ lib.optionals stdenv.hostPlatform.isDarwin [
       darwin.autoSignDarwinBinariesHook
+      actool
     ];
 
     inherit seshat;
@@ -163,6 +165,10 @@ stdenv.mkDerivation (
       })
     ];
 
+    stripDebugList = lib.optionals stdenv.hostPlatform.isDarwin [
+      "Applications/Element.app/Contents/MacOS"
+    ];
+
     passthru = {
       # run with: nix-shell ./maintainers/scripts/update.nix --argstr package element-desktop
       updateScript = ./update.sh;
