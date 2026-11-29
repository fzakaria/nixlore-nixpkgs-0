From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dusklight: fix build by pinning luau to 0.734
Date: Sun, 29 Nov 2026 11:17:24 +0000
Message-ID: <594985.patch.8a6988e9691a@nixpkgs.nixlore.dev>
In-Reply-To: <594985@nixpkgs.nixlore.dev>
References: <594985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594985/commits/8a6988e9691ae1bc5e4f70d3d6c9d1b79a71dcc8
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/du/dusklight/package.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/du/dusklight/package.nix b/pkgs/by-name/du/dusklight/package.nix
index 765037902067..e9e26cbdc887 100644
--- a/pkgs/by-name/du/dusklight/package.nix
+++ b/pkgs/by-name/du/dusklight/package.nix
@@ -25,7 +25,6 @@
   libxrandr,
   libxscrnsaver,
   libxtst,
-  luau,
   makeWrapper,
   miniz,
   ninja,
@@ -141,6 +140,13 @@ let
     tag = "twilit-v1";
     hash = "sha256-09sjxnCl1ZOJHTFUIBhwpR4zK6+uCScknjE7YDlUvJw=";
   };
+  # the version upstream pins, luau >= 0.747 dropped the 64-bit integer API
+  luauSrc = fetchFromGitHub {
+    owner = "luau-lang";
+    repo = "luau";
+    tag = "0.734";
+    hash = "sha256-s3UdKdMVc7PNKZpD+ZutC/+ux3UsGW7HSDjhbagTJgM=";
+  };
   # dusklight expects the amalgamated source code from the github release
   minizAmalgamSrc = miniz.overrideAttrs (old: {
     pname = "miniz-amalgam-source";
@@ -254,7 +260,7 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_FUNCHOOK" funchookSrc.outPath)
     (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_IMGUI" imguiSrc.outPath)
     (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_LUABRIDGE3" luaBridge3Src.outPath)
-    (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_LUAU" luau.src.outPath)
+    (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_LUAU" luauSrc.outPath)
     (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_MINIZ" minizAmalgamSrc.outPath)
     (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_PICOSHA2" picosha2Src.outPath)
     (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_RMLUI" rmluiSrc.outPath)
