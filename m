From: "Atemu" <git@atemu.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] zxing-cpp: use nix-update-script
Date: Wed, 11 Nov 2026 19:31:02 +0000
Message-ID: <586875.patch.74e174795474@nixpkgs.nixlore.dev>
In-Reply-To: <586875@nixpkgs.nixlore.dev>
References: <586875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586875/commits/74e174795474bf964f98692e614292ff4f38dbc1
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would attempt to pull in release candidates otherwise. Cf.
https://github.com/NixOS/nixpkgs/pull/590167

Suggested-by: Aliaksandr <grubian2@gmail.com>
---
 pkgs/by-name/zx/zxing-cpp/package.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/zx/zxing-cpp/package.nix b/pkgs/by-name/zx/zxing-cpp/package.nix
index 8593e54291d8..7577c7613a16 100644
--- a/pkgs/by-name/zx/zxing-cpp/package.nix
+++ b/pkgs/by-name/zx/zxing-cpp/package.nix
@@ -2,7 +2,7 @@
   lib,
   cmake,
   fetchFromGitHub,
-  gitUpdater,
+  nix-update-script,
   python3,
   stdenv,
   libzint,
@@ -52,9 +52,7 @@ stdenv.mkDerivation (finalAttrs: {
     tests = {
       inherit (python3.pkgs) zxing-cpp;
     };
-    updateScript = gitUpdater {
-      rev-prefix = "v";
-    };
+    updateScript = nix-update-script { };
   };
 
   meta = {
