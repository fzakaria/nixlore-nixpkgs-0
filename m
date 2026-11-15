From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] libghostty-vt: add pkg-config & cmake tests to passthru.tests
Date: Sun, 15 Nov 2026 14:47:45 +0000
Message-ID: <588617.patch.132319053df7@nixpkgs.nixlore.dev>
In-Reply-To: <588617@nixpkgs.nixlore.dev>
References: <588617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588617/commits/132319053df7d66d2749af5f711f3c12fe58b0f3
X-GitHub-Login: adamcstephens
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
 
