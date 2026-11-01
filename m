From: "Adam Dinwoodie" <adam@dinwoodie.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/12] prusa-slicer: use properly packaged nanosvg-fltk
Date: Sun, 01 Nov 2026 15:21:26 +0000
Message-ID: <581801.patch.46857b1fbc96@nixpkgs.nixlore.dev>
In-Reply-To: <581801@nixpkgs.nixlore.dev>
References: <581801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581801/commits/46857b1fbc96bfe0ab1982b6d017f1ceb5728daf
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No derivation changes as a result of this commit.
---
 pkgs/by-name/pr/prusa-slicer/package.nix | 13 +------------
 1 file changed, 1 insertion(+), 12 deletions(-)

diff --git a/pkgs/by-name/pr/prusa-slicer/package.nix b/pkgs/by-name/pr/prusa-slicer/package.nix
index 0ee4a3227003..3de94f26f347 100644
--- a/pkgs/by-name/pr/prusa-slicer/package.nix
+++ b/pkgs/by-name/pr/prusa-slicer/package.nix
@@ -22,7 +22,7 @@
   hidapi,
   libpng,
   mpfr,
-  nanosvg,
+  nanosvg-fltk,
   nlopt,
   nlohmann_json,
   opencascade-occt_7_6_1,
@@ -46,17 +46,6 @@
   opencascade-override ? null,
 }:
 let
-  nanosvg-fltk = nanosvg.overrideAttrs (old: {
-    pname = "nanosvg-fltk";
-    version = "unstable-2022-12-22";
-
-    src = fetchFromGitHub {
-      owner = "fltk";
-      repo = "nanosvg";
-      rev = "abcd277ea45e9098bed752cf9c6875b533c0892f";
-      hash = "sha256-WNdAYu66ggpSYJ8Kt57yEA4mSTv+Rvzj9Rm1q765HpY=";
-    };
-  });
   wxGTK-override' = if wxGTK-override == null then wxwidgets_3_2 else wxGTK-override;
   opencascade-override' =
     if opencascade-override == null then opencascade-occt_7_6_1 else opencascade-override;
