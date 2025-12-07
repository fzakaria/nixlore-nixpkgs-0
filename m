From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/31] freebsd.drm-kmod{-firmware}: update versions, use 6.6-lts for FreeBSD 15.x
Date: Sun, 07 Dec 2025 05:39:00 +0000
Message-ID: <468621.patch.1e31522b965f@nixpkgs.nixlore.dev>
In-Reply-To: <468621@nixpkgs.nixlore.dev>
References: <468621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468621/commits/1e31522b965fa859c588a1f26e995258f6a047f0
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../bsd/freebsd/pkgs/drm-kmod-firmware.nix     |  5 +++--
 .../bsd/freebsd/pkgs/drm-kmod/package.nix      |  9 +++++++--
 .../bsd/freebsd/pkgs/drm-kmod/update.py        |  2 +-
 .../bsd/freebsd/pkgs/drm-kmod/versions.json    | 18 ++++++++++++------
 4 files changed, 23 insertions(+), 11 deletions(-)

diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/drm-kmod-firmware.nix b/pkgs/os-specific/bsd/freebsd/pkgs/drm-kmod-firmware.nix
index 4f4595b1b6fb..9ca8c835e5e0 100644
--- a/pkgs/os-specific/bsd/freebsd/pkgs/drm-kmod-firmware.nix
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/drm-kmod-firmware.nix
@@ -8,16 +8,17 @@
   withIntel ? true,
 }:
 mkDerivation rec {
+  path = "...";
   pname =
     "drm-kmod-firmware" + lib.optionalString withAmd "-amd" + lib.optionalString withIntel "-intel";
 
-  version = "20230625_8";
+  version = "20230625_4";  # there is a _8 but freebsd-ports is pinned to _4
 
   src = fetchFromGitHub {
     owner = "freebsd";
     repo = "drm-kmod-firmware";
     rev = version;
-    hash = "sha256-Ly9B0zf+YODel/X1sZYVVUVWh38faNLhkcXcjEnQwII=";
+    hash = "sha256-RS8uXZMYoHfjDSC0OUJUU81eR8rLlEgFhuh+Y7+kXtA=";
   };
 
   extraNativeBuildInputs = [ buildFreebsd.xargs-j ];
diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/drm-kmod/package.nix b/pkgs/os-specific/bsd/freebsd/pkgs/drm-kmod/package.nix
index e6612f2ae90f..fa2c60fbda78 100644
--- a/pkgs/os-specific/bsd/freebsd/pkgs/drm-kmod/package.nix
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/drm-kmod/package.nix
@@ -11,9 +11,9 @@ let
   reldate = lib.toIntBase10 versionData.reldate;
   branch =
     if reldate >= 1500008 then
-      "6.1-lts"
+      "6.6-lts"
     else if reldate >= 1400097 then
-      "5.15-lts"
+      "6.1-lts"
     else if reldate >= 1302000 then
       "5.10-lts"
     else
@@ -25,6 +25,7 @@ mkDerivation {
   # this derivation is tricky; it is not an in-tree FreeBSD build but it is meant to be built
   # at the same time as the in-tree FreeBSD code, so it expects the same environment. Therefore,
   # it is appropriate to use the freebsd mkDerivation.
+  path = "...";
   pname = "drm-kmod";
   version = branch;
 
@@ -53,6 +54,10 @@ mkDerivation {
 
   KMODDIR = "${placeholder "out"}/kernel";
 
+  preBuild = ''
+    mkdir -p linuxkpi/dummy/include
+  '';
+
   meta = {
     description = "Linux drm driver, ported to FreeBSD";
     platforms = lib.platforms.freebsd;
diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/drm-kmod/update.py b/pkgs/os-specific/bsd/freebsd/pkgs/drm-kmod/update.py
index c724e3cbd104..cb3a4c592446 100755
--- a/pkgs/os-specific/bsd/freebsd/pkgs/drm-kmod/update.py
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/drm-kmod/update.py
@@ -5,7 +5,7 @@ import subprocess
 import json
 import os.path
 
-BRANCHES = ["5.10-lts", "5.15-lts", "6.1-lts"]
+BRANCHES = ["5.10-lts", "5.15-lts", "6.1-lts", "6.6-lts"]
 BASE_DIR = os.path.dirname(os.path.abspath(__file__))
 
 versions = dict()
diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/drm-kmod/versions.json b/pkgs/os-specific/bsd/freebsd/pkgs/drm-kmod/versions.json
index 9375e53e9d4d..bd413bf3d5aa 100644
--- a/pkgs/os-specific/bsd/freebsd/pkgs/drm-kmod/versions.json
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/drm-kmod/versions.json
@@ -1,20 +1,26 @@
 {
   "5.10-lts": {
-    "hash": "sha256-6v8FhaEch9fJfo0/1UXeo0bcZh5n4Y2TyAsyHmCBJgw=",
+    "hash": "sha256-cmjdoqgCs4Rm7z0VzlDB5eJGdEWKl9uqZ+vcHqc6gbU=",
     "owner": "freebsd",
     "repo": "drm-kmod",
-    "rev": "e7950546196d44af502dd6abf162d1453f6f0dd0"
+    "rev": "17498c322eeae74eea80d4c2589540a059bb59e5"
   },
   "5.15-lts": {
-    "hash": "sha256-i768QfnYo2hqxnoCEnfYqOurDSRwkAsC4qsP7TUalxc=",
+    "hash": "sha256-R/OHaqjzY4CkUeW/zNj34UzUr8nRk0iALShHQa7efZU=",
     "owner": "freebsd",
     "repo": "drm-kmod",
-    "rev": "d7dc64fb8e63208afaca01e6d48284aa2305df35"
+    "rev": "9efcad4186ed869300e41b759598c3cb057b0753"
   },
   "6.1-lts": {
-    "hash": "sha256-+CsqQ0beJgoO3SSWzwLcAO8JP15oaDW9HR+bxwPaan4=",
+    "hash": "sha256-CWLUA8SGhQ8FZ/8y1iKhLdK7qx0r4IHLnNG2+oQkHBw=",
     "owner": "freebsd",
     "repo": "drm-kmod",
-    "rev": "f2d6d4b58446fa45de575bae76d6435439b3ca8b"
+    "rev": "f52b90d97d3bcefe4b2f09cad1ae668ffff99c53"
+  },
+  "6.6-lts": {
+    "hash": "sha256-XY+Q2AqS3t2rPL/aaFzjaOUgAn5IL0bXUPjkzp+qz1Y=",
+    "owner": "freebsd",
+    "repo": "drm-kmod",
+    "rev": "b0b44e1905934a37d8d4870791b36b3e8ff1face"
   }
 }
