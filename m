From: "Lukas Wurzinger" <lukas@wrz.one>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hiraeth: drop
Date: Wed, 19 Aug 2026 19:58:36 +0000
Message-ID: <554445.patch.3ae880a37843@nixpkgs.nixlore.dev>
In-Reply-To: <554445@nixpkgs.nixlore.dev>
References: <554445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554445/commits/3ae880a37843e98f2d3c43f33afe77f964ab545c
X-GitHub-Login: lukaswrz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hi/hiraeth/package.nix | 26 --------------------------
 pkgs/top-level/aliases.nix          |  1 +
 2 files changed, 1 insertion(+), 26 deletions(-)
 delete mode 100644 pkgs/by-name/hi/hiraeth/package.nix

diff --git a/pkgs/by-name/hi/hiraeth/package.nix b/pkgs/by-name/hi/hiraeth/package.nix
deleted file mode 100644
index 15db36dae618..000000000000
--- a/pkgs/by-name/hi/hiraeth/package.nix
+++ /dev/null
@@ -1,26 +0,0 @@
-{
-  lib,
-  buildGoModule,
-  fetchFromGitHub,
-}:
-buildGoModule (finalAttrs: {
-  pname = "hiraeth";
-  version = "1.1.1";
-
-  src = fetchFromGitHub {
-    owner = "lukaswrz";
-    repo = "hiraeth";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-GPDGwrYVy9utp5u4iyf0PqIAlI/izcwAsj4yFStYmTE=";
-  };
-
-  vendorHash = "sha256-bp9xDB7tplHEBR1Z+Ouks2ZwcktAhaZ/zSSPcu7LWr8=";
-
-  meta = {
-    description = "Share files with an expiration date";
-    homepage = "https://github.com/lukaswrz/hiraeth";
-    license = lib.licenses.agpl3Plus;
-    maintainers = [ lib.maintainers.lukaswrz ];
-    mainProgram = "hiraeth";
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 61d9138a0591..ded01e021964 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1111,6 +1111,7 @@ mapAliases {
   hiddify-app = throw "hiddify-app has been removed, since it is unmaintained"; # Added 2025-08-20
   himitsu-firefox = throw "himitsu-firefox has been removed because it has been marked as broken since at least November 2024."; # Added 2025-10-11
   hiPrio = warnAlias "'hiPrio' has been removed from pkgs, use `lib.hiPrio` instead" lib.hiPrio; # Added 2025-10-30
+  hiraeth = throw "hiraeth has been removed due to being unmaintained upstream";
   hobbes = throw "hobbes has been removed, as it does not build with supported LLVM versions"; # Added 2025-08-20
   hop = throw "'hop' has been removed due to lack of maintenance"; # Added 2025-11-08
   hors = throw "'hors' has been removed due to being unmaintained upstream"; # Added 2026-05-04
