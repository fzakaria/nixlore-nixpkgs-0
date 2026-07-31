From: "Aleksi Hannula" <ahannula4+nixgit@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] minimal-bootstrap.gnused-static: 4.9 -> 4.10
Date: Fri, 31 Jul 2026 19:50:35 +0000
Message-ID: <547879.patch.4af58188ea8c@nixpkgs.nixlore.dev>
In-Reply-To: <547879@nixpkgs.nixlore.dev>
References: <547879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547879/commits/4af58188ea8c21ac34cf72dd9a5ba2b8deb448ed
X-GitHub-Login: Gskartwii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added linux-headers to the include path, the new version of the
vendored gnulib depends on a few headers.
---
 .../os-specific/linux/minimal-bootstrap/gnused/static.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/minimal-bootstrap/gnused/static.nix b/pkgs/os-specific/linux/minimal-bootstrap/gnused/static.nix
index 90346ee634ba..e8a39c7fbc67 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/gnused/static.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/gnused/static.nix
@@ -13,16 +13,17 @@
   diffutils,
   findutils,
   gnutar,
+  linux-headers,
   xz,
 }:
 let
   inherit (import ./common.nix { inherit lib; }) meta;
   pname = "gnused-static";
-  version = "4.9";
+  version = "4.10";
 
   src = fetchurl {
     url = "mirror://gnu/sed/sed-${version}.tar.xz";
-    hash = "sha256-biJrcy4c1zlGStaGK9Ghq6QteYKSLaelNRljHSSXUYE=";
+    hash = "sha256-uOchgrLslqNXTimYxHt6qmTMIM4ADY6awxPMB87PKMc=";
   };
 in
 bash.runCommand "${pname}-${version}"
@@ -60,7 +61,8 @@ bash.runCommand "${pname}-${version}"
       --build=${buildPlatform.config} \
       --host=${hostPlatform.config} \
       --disable-dependency-tracking \
-      --disable-nls
+      --disable-nls \
+      CFLAGS="-I${linux-headers}/include"
 
     # Build
     make -j $NIX_BUILD_CORES
