From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] metaBuildEnv: drop
Date: Sun, 08 Feb 2026 19:24:16 +0000
Message-ID: <488425.patch.6395f45437c9@nixpkgs.nixlore.dev>
In-Reply-To: <488425@nixpkgs.nixlore.dev>
References: <488425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488425/commits/6395f45437c99164e2fa0f81d0fe14e3213a5cf6
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this package hasn't been touched or gotten updates since 2008 and the upstream website is dead

it isn't used anywhere in nixpkgs
---
 pkgs/by-name/me/metaBuildEnv/package.nix | 19 -------------------
 pkgs/top-level/aliases.nix               |  1 +
 2 files changed, 1 insertion(+), 19 deletions(-)
 delete mode 100644 pkgs/by-name/me/metaBuildEnv/package.nix

diff --git a/pkgs/by-name/me/metaBuildEnv/package.nix b/pkgs/by-name/me/metaBuildEnv/package.nix
deleted file mode 100644
index 3c9bc1ad7682..000000000000
--- a/pkgs/by-name/me/metaBuildEnv/package.nix
+++ /dev/null
@@ -1,19 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "meta-build-env";
-  version = "0.1";
-
-  src = fetchurl {
-    url = "http://www.meta-environment.org/releases/meta-build-env-${finalAttrs.version}.tar.gz";
-    sha256 = "1imn1gaan4fv73v8w3k3lgyjzkcn7bdp69k6hlz0vqdg17ysd1x3";
-  };
-
-  meta = {
-    platforms = lib.platforms.unix;
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 45239bd1f633..a5820b81f05d 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1239,6 +1239,7 @@ mapAliases {
   meilisearch_1_11 = throw "'meilisearch_1_11' has been removed, as it is no longer supported"; # Added 2025-10-03
   melmatcheq.lv2 = melmatcheq-lv2; # Added 2025-09-27
   meshlab-unstable = throw "meshlab-unstable has been removed, as it was behind meshlab"; # Added 2025-09-21
+  metaBuildEnv = throw "'metaBuildEnv' has been removed, due to it being ancient unmaintained software"; # Added 2026-02-11
   meteo = throw "'meteo' has been removed as it was unmaintained and depends on deprecated webkitgtk_4_0"; # Added 2025-10-09
   microcodeAmd = throw "'microcodeAmd' has been renamed to/replaced by 'microcode-amd'"; # Converted to throw 2025-10-27
   microcodeIntel = throw "'microcodeIntel' has been renamed to/replaced by 'microcode-intel'"; # Converted to throw 2025-10-27
