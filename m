From: "Artemis Tosini" <artemis.tosini@obsidian.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] freebsd.{drm-kmod,drm-kmod-firmware}: update
Date: Fri, 20 Feb 2026 16:30:37 +0000
Message-ID: <492515.patch.b21937d9cfbc@nixpkgs.nixlore.dev>
In-Reply-To: <492515@nixpkgs.nixlore.dev>
References: <492515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492515/commits/b21937d9cfbc74b5f6b7d36f9f5521901972a3b4
X-GitHub-Login: artemist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../bsd/freebsd/pkgs/drm-kmod-firmware.nix       |  5 +++--
 .../bsd/freebsd/pkgs/drm-kmod/package.nix        |  2 ++
 .../bsd/freebsd/pkgs/drm-kmod/versions.json      | 16 ++++++++--------
 3 files changed, 13 insertions(+), 10 deletions(-)

diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/drm-kmod-firmware.nix b/pkgs/os-specific/bsd/freebsd/pkgs/drm-kmod-firmware.nix
index 08cfbc537640..f603795eebe9 100644
--- a/pkgs/os-specific/bsd/freebsd/pkgs/drm-kmod-firmware.nix
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/drm-kmod-firmware.nix
@@ -12,13 +12,13 @@ mkDerivation rec {
   pname =
     "drm-kmod-firmware" + lib.optionalString withAmd "-amd" + lib.optionalString withIntel "-intel";
 
-  version = "20230625_4"; # there is a _8 but freebsd-ports is pinned to _4
+  version = "20250109";
 
   src = fetchFromGitHub {
     owner = "freebsd";
     repo = "drm-kmod-firmware";
     rev = version;
-    hash = "sha256-RS8uXZMYoHfjDSC0OUJUU81eR8rLlEgFhuh+Y7+kXtA=";
+    hash = "sha256-Z+hZpOogUI4GCZcRYElkO0oeCAG0WhBFh7kS3wuo43c=";
   };
 
   outputs = [
@@ -53,6 +53,7 @@ mkDerivation rec {
 
   makeFlags = [
     "DEBUG_FLAGS=-g"
+    "XARGS_J=xargs-j"
   ];
 
   meta = {
diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/drm-kmod/package.nix b/pkgs/os-specific/bsd/freebsd/pkgs/drm-kmod/package.nix
index 3807b9f01c9b..2393ae9dacbe 100644
--- a/pkgs/os-specific/bsd/freebsd/pkgs/drm-kmod/package.nix
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/drm-kmod/package.nix
@@ -52,6 +52,7 @@ mkDerivation rec {
     "-Wno-format" # error: passing 'printf' format string where 'freebsd_kprintf' format string is expected
     "-Wno-sometimes-uninitialized" # this one is actually kind of concerning but it does trip
     "-Wno-unused-function"
+    "-Wno-default-const-init-var-unsafe"
   ];
 
   env = sys.passthru.env;
@@ -68,6 +69,7 @@ mkDerivation rec {
 
   makeFlags = [
     "DEBUG_FLAGS=-g"
+    "XARGS_J=xargs-j"
   ];
 
   meta = {
diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/drm-kmod/versions.json b/pkgs/os-specific/bsd/freebsd/pkgs/drm-kmod/versions.json
index bd413bf3d5aa..d821ab7a6463 100644
--- a/pkgs/os-specific/bsd/freebsd/pkgs/drm-kmod/versions.json
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/drm-kmod/versions.json
@@ -1,26 +1,26 @@
 {
   "5.10-lts": {
-    "hash": "sha256-cmjdoqgCs4Rm7z0VzlDB5eJGdEWKl9uqZ+vcHqc6gbU=",
+    "hash": "sha256-P0rV4lGcPFL4z//Zid3s50tZDwrdih7yJGw5txVh/ew=",
     "owner": "freebsd",
     "repo": "drm-kmod",
-    "rev": "17498c322eeae74eea80d4c2589540a059bb59e5"
+    "rev": "fd1a91620908344a77a60736692b1abf67427b84"
   },
   "5.15-lts": {
-    "hash": "sha256-R/OHaqjzY4CkUeW/zNj34UzUr8nRk0iALShHQa7efZU=",
+    "hash": "sha256-tRr7g4FmNr5qROBwU3+HuGiSGtrkFiBh/PZbAoQg/uM=",
     "owner": "freebsd",
     "repo": "drm-kmod",
-    "rev": "9efcad4186ed869300e41b759598c3cb057b0753"
+    "rev": "97cdc23a6ef02e856ee09a854afcc53f67e5fa7c"
   },
   "6.1-lts": {
-    "hash": "sha256-CWLUA8SGhQ8FZ/8y1iKhLdK7qx0r4IHLnNG2+oQkHBw=",
+    "hash": "sha256-rM3nrx52yQbHwHy3VKlRCg3zdnZ4329UmylZTUIdfhg=",
     "owner": "freebsd",
     "repo": "drm-kmod",
-    "rev": "f52b90d97d3bcefe4b2f09cad1ae668ffff99c53"
+    "rev": "40c83387f83c520349b923fc34444f606e305390"
   },
   "6.6-lts": {
-    "hash": "sha256-XY+Q2AqS3t2rPL/aaFzjaOUgAn5IL0bXUPjkzp+qz1Y=",
+    "hash": "sha256-+OO+iG1geZ7R5fQt+Dugn0PA9r5dTrStaGvZdDr7NuA=",
     "owner": "freebsd",
     "repo": "drm-kmod",
-    "rev": "b0b44e1905934a37d8d4870791b36b3e8ff1face"
+    "rev": "732602980c17f544df5c53c587d0097e4a7322ae"
   }
 }
