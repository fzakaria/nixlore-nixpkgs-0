From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aseprite: 1.3.17 -> 1.3.17.2
Date: Sun, 26 Apr 2026 23:05:02 +0000
Message-ID: <513812.patch.4454da2d785b@nixpkgs.nixlore.dev>
In-Reply-To: <513812@nixpkgs.nixlore.dev>
References: <513812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513812/commits/4454da2d785b41091e1b4a58fde3ecee99dbdbfd
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/as/aseprite/package.nix | 44 +++++++++++-----------------
 1 file changed, 17 insertions(+), 27 deletions(-)

diff --git a/pkgs/by-name/as/aseprite/package.nix b/pkgs/by-name/as/aseprite/package.nix
index 3e24ecc3bef2..320119581331 100644
--- a/pkgs/by-name/as/aseprite/package.nix
+++ b/pkgs/by-name/as/aseprite/package.nix
@@ -8,7 +8,6 @@
   fontconfig,
   freetype,
   giflib,
-  gitUpdater,
   glib,
   harfbuzzFull,
   libicns,
@@ -33,36 +32,29 @@
   zlib,
 }:
 
+let
+  asepriteStrings = fetchFromGitHub {
+    owner = "aseprite";
+    repo = "strings";
+    rev = "0f49265d7e7aea4b862b7d1e670ed969e8a469b8";
+    hash = "sha256-S3YkWA5ECvyyqGvojDhIZci04CTjbJzTQiJ5FZsB4lU=";
+  };
+in
 clangStdenv.mkDerivation (finalAttrs: {
   pname = "aseprite";
-  version = "1.3.17";
-
-  srcs = [
-    (fetchFromGitHub {
-      name = "aseprite-source";
-      owner = "aseprite";
-      repo = "aseprite";
-      tag = "v${finalAttrs.version}";
-      fetchSubmodules = true;
-      hash = "sha256-mBFwcf+Q/h1t7HDuiX6NTAiq0BCZZk6MUid1MuA67LY=";
-    })
-
-    # Translation strings
-    (fetchFromGitHub {
-      name = "aseprite-strings";
-      owner = "aseprite";
-      repo = "strings";
-      rev = "0f49265d7e7aea4b862b7d1e670ed969e8a469b8";
-      hash = "sha256-S3YkWA5ECvyyqGvojDhIZci04CTjbJzTQiJ5FZsB4lU=";
-    })
-  ];
+  version = "1.3.17.2";
 
-  # Sets the main build directory to "aseprite-source" since multiple sources are fetched.
-  sourceRoot = "aseprite-source";
+  src = fetchFromGitHub {
+    owner = "aseprite";
+    repo = "aseprite";
+    tag = "v${finalAttrs.version}";
+    fetchSubmodules = true;
+    hash = "sha256-+rLrk/c3WLqNhXQ7J0eeqZ3h4PsbZad61Cxw0RubWgk=";
+  };
 
   # Translation files are copied without overwriting existing ones to preserve the potentially more up-to-date English file from the main source.
   postUnpack = ''
-    cp --no-clobber $PWD/aseprite-strings/* ./aseprite-source/data/strings
+    cp --no-clobber ${asepriteStrings}/* "$sourceRoot/data/strings"
   '';
 
   nativeBuildInputs = [
@@ -183,8 +175,6 @@ clangStdenv.mkDerivation (finalAttrs: {
     rmdir "$out/bin" 2>/dev/null || true
   '';
 
-  passthru.updateScript = gitUpdater { rev-prefix = "v"; };
-
   meta = {
     homepage = "https://www.aseprite.org/";
     description = "Animated sprite editor & pixel art tool";
