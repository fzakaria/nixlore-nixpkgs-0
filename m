From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] libghostty-vt: add pkg-config & cmake tests to passthru.tests
Date: Sun, 01 Nov 2026 18:55:11 +0000
Message-ID: <581882.patch.a36d7525c5a4@nixpkgs.nixlore.dev>
In-Reply-To: <581882@nixpkgs.nixlore.dev>
References: <581882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581882/commits/a36d7525c5a47c96ac9a9e557ded21649e9ee937
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Based on changes from https://github.com/NixOS/nixpkgs/pull/581011

Co-authored-by: eymeric <hatchchien@protonmail.com>
---
 pkgs/by-name/li/libghostty-vt/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/li/libghostty-vt/package.nix b/pkgs/by-name/li/libghostty-vt/package.nix
index 80450d0e4984..99a504b70043 100644
--- a/pkgs/by-name/li/libghostty-vt/package.nix
+++ b/pkgs/by-name/li/libghostty-vt/package.nix
@@ -107,6 +107,15 @@ stdenv.mkDerivation (finalAttrs: {
           nativeBuildInputs = [ nixfmt ];
         } "nixfmt - < ${finalAttrs.src}/deps/packages.nix > $out";
       };
+      pkg-config = testers.hasPkgConfigModules {
+        package = finalAttrs.finalPackage.dev;
+        versionCheck = true;
+      };
+      cmake-config = testers.hasCmakeConfigModules {
+        package = finalAttrs.finalPackage.dev;
+        moduleNames = [ "ghostty-vt" ];
+        versionCheck = true;
+      };
     };
   };
 
