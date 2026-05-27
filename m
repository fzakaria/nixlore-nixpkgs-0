From: "Perchun Pak" <git@perchun.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/17] zellijPlugins: add dtomvan to maintainers
Date: Wed, 27 May 2026 19:49:35 +0000
Message-ID: <524984.patch.551ba38c4af4@nixpkgs.nixlore.dev>
In-Reply-To: <524984@nixpkgs.nixlore.dev>
References: <524984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524984/commits/551ba38c4af4eb1967d5ee66d3834f42adbf2f57
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ze/zellij/plugins/default.nix                 | 7 ++++++-
 pkgs/by-name/ze/zellij/plugins/rust/jbz.nix                | 1 -
 .../ze/zellij/plugins/rust/vim-zellij-navigator.nix        | 1 -
 pkgs/by-name/ze/zellij/plugins/rust/zjstatus.nix           | 1 -
 4 files changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ze/zellij/plugins/default.nix b/pkgs/by-name/ze/zellij/plugins/default.nix
index 2fd950c0504e..421386130ace 100644
--- a/pkgs/by-name/ze/zellij/plugins/default.nix
+++ b/pkgs/by-name/ze/zellij/plugins/default.nix
@@ -44,7 +44,12 @@ let
       };
 
       meta = pkg.meta // {
-        maintainers = pkg.meta.maintainers or [ ] ++ [ lib.maintainers.PerchunPak ];
+        maintainers =
+          pkg.meta.maintainers or [ ]
+          ++ (with lib.maintainers; [
+            PerchunPak
+            dtomvan
+          ]);
         platforms = pkg.meta.platforms or zellij.platforms;
       };
     });
diff --git a/pkgs/by-name/ze/zellij/plugins/rust/jbz.nix b/pkgs/by-name/ze/zellij/plugins/rust/jbz.nix
index f46df69e428e..2336f8fe241a 100644
--- a/pkgs/by-name/ze/zellij/plugins/rust/jbz.nix
+++ b/pkgs/by-name/ze/zellij/plugins/rust/jbz.nix
@@ -27,6 +27,5 @@ rustPlatform.buildRustPackage (finalAttrs: {
     homepage = "https://github.com/nim65s/jbz";
     changelog = "https://github.com/nim65s/jbz/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ PerchunPak ];
   };
 })
diff --git a/pkgs/by-name/ze/zellij/plugins/rust/vim-zellij-navigator.nix b/pkgs/by-name/ze/zellij/plugins/rust/vim-zellij-navigator.nix
index 6697d1138d8e..75adb28570f0 100644
--- a/pkgs/by-name/ze/zellij/plugins/rust/vim-zellij-navigator.nix
+++ b/pkgs/by-name/ze/zellij/plugins/rust/vim-zellij-navigator.nix
@@ -21,6 +21,5 @@ rustPlatform.buildRustPackage (finalAttrs: {
     homepage = "https://github.com/hiasr/vim-zellij-navigator";
     changelog = "https://github.com/hiasr/vim-zellij-navigator/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ PerchunPak ];
   };
 })
diff --git a/pkgs/by-name/ze/zellij/plugins/rust/zjstatus.nix b/pkgs/by-name/ze/zellij/plugins/rust/zjstatus.nix
index d9418642f7a8..c49679d56a92 100644
--- a/pkgs/by-name/ze/zellij/plugins/rust/zjstatus.nix
+++ b/pkgs/by-name/ze/zellij/plugins/rust/zjstatus.nix
@@ -25,6 +25,5 @@ rustPlatform.buildRustPackage (finalAttrs: {
     homepage = "https://github.com/dj95/zjstatus";
     changelog = "https://github.com/dj95/zjstatus/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ PerchunPak ];
   };
 })
