From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] libretro.melondsds: use zlib from nixpkgs
Date: Thu, 12 Nov 2026 14:12:38 +0000
Message-ID: <587210.patch.5fbdd0757830@nixpkgs.nixlore.dev>
In-Reply-To: <587210@nixpkgs.nixlore.dev>
References: <587210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587210/commits/5fbdd07578301f3260b9d4fcf8ea4d8fd818ccda
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream now pins zlib 1.3.2, the version in nixpkgs, which builds and
links fine, so use its source instead of a separate fetch.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/li/libretroPackages/cores/melondsds.nix | 11 +++--------
 1 file changed, 3 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/melondsds.nix b/pkgs/by-name/li/libretroPackages/cores/melondsds.nix
index f1f08a21279b..aba5ecabb75b 100644
--- a/pkgs/by-name/li/libretroPackages/cores/melondsds.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/melondsds.nix
@@ -17,8 +17,10 @@
   nix-prefetch-git,
   cmake,
   span-lite,
+  srcOnly,
   gitUpdater,
   writeShellApplication,
+  zlib,
 }:
 let
   # NOTE: before changing the following fetches, see the updateScript below
@@ -53,13 +55,6 @@ let
     rev = "4e015a7e8eb0d61c34e6928676c8c78881a72d73";
     hash = "sha256-J5wAqF5yQ5KYArJJyKzaqscWsXq+KAPKXybYfVgasXs=";
   };
-  # using nixpkgs zlib gives a linking error
-  zlib-src = fetchFromGitHub {
-    owner = "madler";
-    repo = "zlib";
-    rev = "216c70c020aa53f0c40920d155f808b6b59c9acb";
-    hash = "sha256-Sthd9RsydSLaITNlBp6g1X35WKZdS4h7gr0QhRqdGoI=";
-  };
 in
 mkLibretroCore rec {
   core = "melondsds";
@@ -94,7 +89,7 @@ mkLibretroCore rec {
     (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_LIBRETRO-COMMON" "${libretro-common-src}")
     (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_EMBED-BINARIES" "${embed-binaries-src}")
     (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_GLM" "${glm.src}")
-    (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_ZLIB" "${zlib-src}")
+    (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_ZLIB" "${srcOnly zlib}")
     (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_LIBSLIRP" "${libslirp.src}")
     (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_PNTR" "${pntr-src}")
     (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_FMT" "${fmt_12.src}")
