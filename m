From: "gbhu753" <gbhu753@aucklanduni.ac.nz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdePackages.syntax-highlighting: add darwin support
Date: Tue, 28 Jul 2026 13:04:57 +0000
Message-ID: <546680.patch.c8bd68ca9f2d@nixpkgs.nixlore.dev>
In-Reply-To: <546680@nixpkgs.nixlore.dev>
References: <546680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546680/commits/c8bd68ca9f2d64e27dd25e8f7a4d11157a688c36
X-GitHub-Login: GBHU753
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/frameworks/syntax-highlighting/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/kde/frameworks/syntax-highlighting/default.nix b/pkgs/kde/frameworks/syntax-highlighting/default.nix
index 7985dcb95702..20d9e79c068f 100644
--- a/pkgs/kde/frameworks/syntax-highlighting/default.nix
+++ b/pkgs/kde/frameworks/syntax-highlighting/default.nix
@@ -1,4 +1,5 @@
 {
+  lib,
   mkKdeDerivation,
   qtdeclarative,
   qttools,
@@ -12,5 +13,8 @@ mkKdeDerivation {
     qttools
     perl
   ];
-  meta.mainProgram = "ksyntaxhighlighter6";
+  meta = {
+    mainProgram = "ksyntaxhighlighter6";
+    platforms = lib.platforms.linux ++ lib.platforms.freebsd ++ lib.platforms.darwin;
+  };
 }
