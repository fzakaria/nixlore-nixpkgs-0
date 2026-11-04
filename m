From: "Pavol Rusnak" <pavol@rusnak.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clightning: 26.06.9 -> 26.06.10
Date: Wed, 04 Nov 2026 17:28:56 +0000
Message-ID: <583251.patch.7ebc8a799cd7@nixpkgs.nixlore.dev>
In-Reply-To: <583251@nixpkgs.nixlore.dev>
References: <583251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583251/commits/7ebc8a799cd77946421edcab192fc42eeea40ff6
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clightning/package.nix | 17 +++++++++++++----
 1 file changed, 13 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/cl/clightning/package.nix b/pkgs/by-name/cl/clightning/package.nix
index 036e4160064e..a39fb08e35e4 100644
--- a/pkgs/by-name/cl/clightning/package.nix
+++ b/pkgs/by-name/cl/clightning/package.nix
@@ -29,13 +29,22 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "clightning";
-  version = "26.06.9";
+  version = "26.06.10";
 
   src = fetchurl {
     url = "https://github.com/ElementsProject/lightning/releases/download/v${finalAttrs.version}/clightning-v${finalAttrs.version}.zip";
-    hash = "sha256-rDextsQbbGDPBt2M11APH6sEQRzy87wSaDjYyvq0U40=";
+    hash = "sha256-SRRWHm0QjazKAYPX5rOxwiTFgFl93Ls5cpnvWw/MMjA=";
   };
 
+  # Release archives can contain future-dated files (v26.06.10 used
+  # 2026-11-05 00:00 for every file). Until that time, a future-dated Makefile
+  # causes make to loop on ./configure --reconfigure without compiling.
+  # Normalize mtimes to avoid this in future releases and backports;
+  # a build after the archive's timestamp would hide the issue.
+  postUnpack = ''
+    find "$sourceRoot" -exec touch -h -d @1 {} +
+  '';
+
   # when building on darwin we need cctools to provide the correct libtool
   # as libwally-core detects the host as darwin and tries to add the -static
   # option to libtool, also we have to add the modified gsed package.
@@ -85,8 +94,8 @@ stdenv.mkDerivation (finalAttrs: {
         ''
       else
         ''
-          substituteInPlace external/libwally-core/tools/autogen.sh --replace gsed sed && \
-            substituteInPlace external/libwally-core/configure.ac --replace gsed sed
+          substituteInPlace external/libwally-core/tools/autogen.sh --replace-fail gsed sed && \
+            substituteInPlace external/libwally-core/configure.ac --replace-fail gsed sed
         ''
     );
 
