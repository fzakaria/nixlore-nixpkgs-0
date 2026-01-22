From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/16] curseofwar: move to pkgs/by-name
Date: Thu, 22 Jan 2026 07:33:46 +0000
Message-ID: <482587.patch.ae6b3ca429cb@nixpkgs.nixlore.dev>
In-Reply-To: <482587@nixpkgs.nixlore.dev>
References: <482587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482587/commits/ae6b3ca429cb8e1fa8284ab84b10c4bfccedd019
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/by-name/cu/curseofwar/package.nix | 40 ++++++++++++++++++++++++++
 pkgs/games/curseofwar/default.nix      | 39 -------------------------
 pkgs/top-level/all-packages.nix        |  6 ++--
 3 files changed, 44 insertions(+), 41 deletions(-)
 create mode 100644 pkgs/by-name/cu/curseofwar/package.nix
 delete mode 100644 pkgs/games/curseofwar/default.nix

diff --git a/pkgs/by-name/cu/curseofwar/package.nix b/pkgs/by-name/cu/curseofwar/package.nix
new file mode 100644
index 000000000000..42760add1d98
--- /dev/null
+++ b/pkgs/by-name/cu/curseofwar/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  withSDL ? false,
+  ncurses,
+  SDL,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "curseofwar";
+  version = "1.3.0";
+
+  src = fetchFromGitHub {
+    owner = "a-nikolaev";
+    repo = "curseofwar";
+    rev = "v${finalAttrs.version}";
+    sha256 = "1wd71wdnj9izg5d95m81yx3684g4zdi7fsy0j5wwnbd9j34ilz1i";
+  };
+
+  buildInputs = [
+    ncurses
+    (if withSDL then SDL else null)
+  ];
+
+  makeFlags = (lib.optional withSDL "SDL=yes") ++ [
+    "PREFIX=$(out)"
+    # force platform's cc on darwin, otherwise gcc is used
+    "CC=${stdenv.cc.targetPrefix}cc"
+  ];
+
+  meta = {
+    description = "Fast-paced action strategy game";
+    homepage = "https://a-nikolaev.github.io/curseofwar/";
+    license = lib.licenses.gpl3;
+    mainProgram = if withSDL then "curseofwar-sdl" else "curseofwar";
+    maintainers = with lib.maintainers; [ fgaz ];
+    platforms = lib.platforms.all;
+  };
+})
diff --git a/pkgs/games/curseofwar/default.nix b/pkgs/games/curseofwar/default.nix
deleted file mode 100644
index a6f411ca53ce..000000000000
--- a/pkgs/games/curseofwar/default.nix
+++ /dev/null
@@ -1,39 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  ncurses,
-  SDL,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "curseofwar";
-  version = "1.3.0";
-
-  src = fetchFromGitHub {
-    owner = "a-nikolaev";
-    repo = "curseofwar";
-    rev = "v${finalAttrs.version}";
-    sha256 = "1wd71wdnj9izg5d95m81yx3684g4zdi7fsy0j5wwnbd9j34ilz1i";
-  };
-
-  buildInputs = [
-    ncurses
-    SDL
-  ];
-
-  makeFlags = (lib.optionals (SDL != null) [ "SDL=yes" ]) ++ [
-    "PREFIX=$(out)"
-    # force platform's cc on darwin, otherwise gcc is used
-    "CC=${stdenv.cc.targetPrefix}cc"
-  ];
-
-  meta = {
-    description = "Fast-paced action strategy game";
-    homepage = "https://a-nikolaev.github.io/curseofwar/";
-    license = lib.licenses.gpl3;
-    mainProgram = if SDL != null then "curseofwar-sdl" else "curseofwar";
-    maintainers = with lib.maintainers; [ fgaz ];
-    platforms = lib.platforms.all;
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ea050fde2cde..c1511cad7e5a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12203,8 +12203,10 @@ with pkgs;
     tileMode = true;
   };
 
-  curseofwar = callPackage ../games/curseofwar { SDL = null; };
-  curseofwar-sdl = callPackage ../games/curseofwar { ncurses = null; };
+  curseofwar-sdl = curseofwar.override {
+    withSDL = true;
+    ncurses = null;
+  };
 
   ddnet-server = ddnet.override { buildClient = false; };
 
