From: "Marcel" <me@m4rc3l.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] modest: drop
Date: Sat, 03 Oct 2026 17:45:46 +0000
Message-ID: <569907.patch.579166472466@nixpkgs.nixlore.dev>
In-Reply-To: <569907@nixpkgs.nixlore.dev>
References: <569907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569907/commits/579166472466a77cfe28621d19e8328ef75ae583
X-GitHub-Login: MarcelCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- its not used by selectolax anymore
- its unmaintained upstream
- its not used within nixpkgs

    ❯ rg modest
    pkgs/by-name/vk/vkd3d/package.nix
    60:      replacement at build-time with some modest source modifications.

    pkgs/by-name/fs/fsv/package.nix
    55:      and analysis. fsv can visualize a modest home directory, a workstation's

    pkgs/by-name/ca/caps/package.nix
    30:      considerations are latency-free realtime operation, modesty of

    pkgs/development/lisp-modules/imported.nix
    74571:  modest-config = (
    74573:      pname = "modest-config";
    74575:      asds = [ "modest-config" ];
    74578:          url = "https://beta.quicklisp.org/archive/modest-config/2018-02-28/modest-config-20180228-git.tgz";
    74580:          system = "modest-config";
    74581:          asd = "modest-config";
    74584:      systems = [ "modest-config" ];
    74591:  modest-config-test = (
    74593:      pname = "modest-config-test";
    74595:      asds = [ "modest-config-test" ];
    74598:          url = "https://beta.quicklisp.org/archive/modest-config/2018-02-28/modest-config-20180228-git.tgz";
    74600:          system = "modest-config-test";
    74601:          asd = "modest-config-test";
    74604:      systems = [ "modest-config-test" ];
    74606:        (getAttr "modest-config" self)

    pkgs/development/r-modules/cran-packages.json
    97078:    "modest": {
    97079:      "name": "modest",
    97084:    "modesto": {
    97085:      "name": "modesto",
---
 pkgs/by-name/mo/modest/package.nix | 35 ------------------------------
 pkgs/top-level/aliases.nix         |  1 +
 2 files changed, 1 insertion(+), 35 deletions(-)
 delete mode 100644 pkgs/by-name/mo/modest/package.nix

diff --git a/pkgs/by-name/mo/modest/package.nix b/pkgs/by-name/mo/modest/package.nix
deleted file mode 100644
index 553640707bde..000000000000
--- a/pkgs/by-name/mo/modest/package.nix
+++ /dev/null
@@ -1,35 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "modest";
-  version = "0-unstable-2021-08-03";
-
-  src = fetchFromGitHub {
-    owner = "lexborisov";
-    repo = "modest";
-    rev = "2540a03259fc62fe15f47e85c20b2eedd5af66de";
-    hash = "sha256-o3asVErtc9CYRb3ZZFE5DYyT/Pjr7TZ79BLPnh6CCT0=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-  ];
-
-  env.NIX_CFLAGS_COMPILE = toString [
-    "-Wno-void-pointer-to-enum-cast"
-    "-Wno-unused-but-set-variable"
-  ];
-
-  meta = {
-    description = "Fast HTML renderer implemented as a pure C99 library with no outside dependencies";
-    homepage = "https://github.com/lexborisov/Modest";
-    license = lib.licenses.lgpl21;
-    maintainers = [ lib.maintainers.drupol ];
-    platforms = lib.platforms.all;
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 4d652df3ba29..0850eac5a26f 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1761,6 +1761,7 @@ mapAliases {
   mmsd = throw "'mmsd' has been removed due to being unmaintained upstream. Consider using 'mmsd-tng' instead"; # Added 2025-06-07
   mmutils = throw "'mmutils' has been removed due to being unmaintained upstream"; # Added 2025-08-29
   moar = warnAlias "`moar` has been renamed to `moor` by upstream in v2.0.0. See https://github.com/walles/moor/pull/305 for more." pkgs.moor; # Added 2025-09-02
+  modest = throw "'modest' has been removed due to being unmaintained upstream"; # Added 2026-10-03
   mojave-gtk-theme = throw "'mojave-gtk-theme' has been removed because it depended on 'gtk-engine-murrine', which was removed because it was unmaintained upstream and depended on GTK 2."; # Added 2026-07-22
   mold-wrapped = warnAlias "'mold-wrapped' has been renamed to 'mold'" pkgs.mold; # Added 2025-11-12
   mongodb-6_0 = throw "mongodb-6_0 has been removed, it's end of life since July 2025"; # Added 2025-07-23
