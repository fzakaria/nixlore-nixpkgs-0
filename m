From: "mow44" <mow44@proton.me>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_openloco:_25.11_=E2=86=92_25.12?=
Date: Sun, 18 Jan 2026 13:28:25 +0000
Message-ID: <481308.patch.a807122bfb7b@nixpkgs.nixlore.dev>
In-Reply-To: <481308@nixpkgs.nixlore.dev>
References: <481308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481308/commits/a807122bfb7be9d026cd16493348c1d3108b3fa1
X-GitHub-Login: mow44
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://openloco.io/news/2025/12/openloco-v25.12.html
---
 pkgs/games/openloco/default.nix | 19 ++++++++++++-------
 1 file changed, 12 insertions(+), 7 deletions(-)

diff --git a/pkgs/games/openloco/default.nix b/pkgs/games/openloco/default.nix
index f6eea70832b1..b4a85cb32abb 100644
--- a/pkgs/games/openloco/default.nix
+++ b/pkgs/games/openloco/default.nix
@@ -22,26 +22,31 @@ let
   };
 
   openloco-objects = fetchurl {
-    url = "https://github.com/OpenLoco/OpenGraphics/releases/download/v0.1.5/objects.zip";
-    sha256 = "fe8943fabad8eb07cebab5354589abd7e798a705f7993bb4d9dab2122b4fe96e";
+    url = "https://github.com/OpenLoco/OpenGraphics/releases/download/v0.1.6/objects.zip";
+    sha256 = "4cea1ab77131650b5475b489445ce65c275b3a23b921456afda4d9c5c83e580c";
   };
 
 in
 stdenv.mkDerivation rec {
   pname = "openloco";
-  version = "25.11";
+  version = "25.12";
 
   src = fetchFromGitHub {
     owner = "OpenLoco";
     repo = "OpenLoco";
     tag = "v${version}";
-    hash = "sha256-ohHTa5ow6wiq0GajqLcOwL9mnjocw+Od93SEaxCR2C0=";
+    hash = "sha256-kne9G+GKbfDJDAI4DDxWFQKK7zp2FhX/rL2ws7iqXKE=";
   };
 
   postPatch = ''
-    # the upstream build process determines the version tag from git; since we
-    # are not using a git checkout, we patch it manually
-    sed -i '/#define OPENLOCO_NAME "OpenLoco"/a#define OPENLOCO_VERSION_TAG "${version}"' src/OpenLoco/src/Version.cpp
+    # the upstream build process determines the version tag, branch
+    # and commit hash from git; since we are not using a git checkout,
+    # we patch it manually
+    sed -i '/#define OPENLOCO_NAME "OpenLoco"/a\
+    #define OPENLOCO_VERSION_TAG "${version}"\
+    #define OPENLOCO_BRANCH "master"\
+    #define OPENLOCO_COMMIT_SHA1_SHORT "b79ace0"'\
+      src/Version/include/OpenLoco/Version.hpp
 
     # prefetch sfl header sources
     grep -q 'GIT_TAG \+${sfl-src.tag}' thirdparty/CMakeLists.txt
