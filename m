From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] curseofwar, curseofwar-sdl: move to by-name, modernize
Date: Sat, 11 Oct 2025 15:56:22 +0000
Message-ID: <451040.patch.45c827878bd4@nixpkgs.nixlore.dev>
In-Reply-To: <451040@nixpkgs.nixlore.dev>
References: <451040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451040/commits/45c827878bd4ff06bf18b4d423827dcaeb2cdb58
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cu/curseofwar-sdl/package.nix |  8 ++++
 pkgs/by-name/cu/curseofwar/package.nix     | 48 ++++++++++++++++++++++
 pkgs/games/curseofwar/default.nix          | 39 ------------------
 pkgs/top-level/all-packages.nix            |  3 --
 4 files changed, 56 insertions(+), 42 deletions(-)
 create mode 100644 pkgs/by-name/cu/curseofwar-sdl/package.nix
 create mode 100644 pkgs/by-name/cu/curseofwar/package.nix
 delete mode 100644 pkgs/games/curseofwar/default.nix

diff --git a/pkgs/by-name/cu/curseofwar-sdl/package.nix b/pkgs/by-name/cu/curseofwar-sdl/package.nix
new file mode 100644
index 000000000000..f7c0c6fffcd0
--- /dev/null
+++ b/pkgs/by-name/cu/curseofwar-sdl/package.nix
@@ -0,0 +1,8 @@
+{
+  curseofwar,
+}:
+
+curseofwar.override {
+  enableNcurses = false;
+  enableSDL = true;
+}
diff --git a/pkgs/by-name/cu/curseofwar/package.nix b/pkgs/by-name/cu/curseofwar/package.nix
new file mode 100644
index 000000000000..8176c2a16882
--- /dev/null
+++ b/pkgs/by-name/cu/curseofwar/package.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  ncurses,
+  SDL,
+  enableNcurses ? true,
+  enableSDL ? false,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "curseofwar";
+  version = "1.3.0";
+
+  src = fetchFromGitHub {
+    owner = "a-nikolaev";
+    repo = "curseofwar";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-MXwayZCpLct5kcBrd2L75BFkRvcB1ZJaeT8maRsPp/E=";
+  };
+
+  nativeBuildInputs = lib.optionals enableSDL [ SDL ]; # for sdl-config during build time
+
+  buildInputs = lib.optionals enableNcurses [ ncurses ] ++ lib.optionals enableSDL [ SDL ];
+
+  strictDeps = true;
+
+  assertions = [
+    (lib.asserts.assertMsg (
+      enableNcurses != enableSDL
+    ) "Exactly one display frontend (enableNcurses or enableSDL) must be enabled")
+  ];
+
+  makeFlags = (lib.optionals enableSDL [ "SDL=yes" ]) ++ [
+    "PREFIX=$(out)"
+    # force platform's cc on darwin, otherwise gcc is used
+    "CC=${stdenv.cc.targetPrefix}cc"
+  ];
+
+  meta = {
+    description = "Fast-paced action strategy game";
+    homepage = "https://a-nikolaev.github.io/curseofwar/";
+    license = lib.licenses.gpl3Plus;
+    mainProgram = if enableSDL then "curseofwar-sdl" else "curseofwar";
+    maintainers = with lib.maintainers; [ fgaz ];
+    platforms = lib.platforms.all;
+  };
+})
diff --git a/pkgs/games/curseofwar/default.nix b/pkgs/games/curseofwar/default.nix
deleted file mode 100644
index 2bf91002024e..000000000000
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
-  meta = with lib; {
-    description = "Fast-paced action strategy game";
-    homepage = "https://a-nikolaev.github.io/curseofwar/";
-    license = licenses.gpl3;
-    mainProgram = if SDL != null then "curseofwar-sdl" else "curseofwar";
-    maintainers = with maintainers; [ fgaz ];
-    platforms = platforms.all;
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7929573bb49d..f0d0a475383b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13358,9 +13358,6 @@ with pkgs;
 
   crawl = callPackage ../games/crawl { };
 
-  curseofwar = callPackage ../games/curseofwar { SDL = null; };
-  curseofwar-sdl = callPackage ../games/curseofwar { ncurses = null; };
-
   ddnet-server = ddnet.override { buildClient = false; };
 
   duckmarines = callPackage ../games/duckmarines { love = love_0_10; };
