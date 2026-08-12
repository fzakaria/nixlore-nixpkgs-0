From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] prettier: add `jk` as maintainer
Date: Wed, 12 Aug 2026 10:57:40 +0000
Message-ID: <551820.patch.8c7a9276d984@nixpkgs.nixlore.dev>
In-Reply-To: <551820@nixpkgs.nixlore.dev>
References: <551820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551820/commits/8c7a9276d9848ad7f5ccc51b1735992dc417de29
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prettier/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/pr/prettier/package.nix b/pkgs/by-name/pr/prettier/package.nix
index c24268b1d036..24c9a630c2c9 100644
--- a/pkgs/by-name/pr/prettier/package.nix
+++ b/pkgs/by-name/pr/prettier/package.nix
@@ -11,7 +11,15 @@
   stdenv,
   versionCheckHook,
   yarn-berry,
+
+  # providing prettier plugins (can be used in combination):
+  # adding plugins that can be loaded by name via `.prettierrc` config
+  # works better with other non-nix prettier users
+  # e.g. `prettier.override { plugins = [ pkgs.prettier-plugin-go-template ]; }`
   plugins ? [ ],
+  # adding plugins via the `--plugin` flag which will auto load them
+  # e.g. prettier.override { plugins-always-on = [ pkgs.prettier-plugin-go-template ]; }
+  plugins-always-on ? [ ],
 }:
 let
   ## Blame NodeJS
@@ -231,6 +239,7 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [
       l0b0
       S0AndS0
+      jk
     ];
   };
 })
