From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/20] cataclysm.bright-nights: init at 0.8.0
Date: Fri, 14 Nov 2025 20:45:35 +0000
Message-ID: <461699.patch.932d16582b9e@nixpkgs.nixlore.dev>
In-Reply-To: <461699@nixpkgs.nixlore.dev>
References: <461699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461699/commits/932d16582b9efe1eb0052b53831d19e69c340aa0
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/cataclysm-dda/bn/default.nix | 46 +++++++++++++++++++++++++
 pkgs/games/cataclysm-dda/default.nix    |  8 +++--
 2 files changed, 52 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/games/cataclysm-dda/bn/default.nix

diff --git a/pkgs/games/cataclysm-dda/bn/default.nix b/pkgs/games/cataclysm-dda/bn/default.nix
new file mode 100644
index 000000000000..e99bbe93960b
--- /dev/null
+++ b/pkgs/games/cataclysm-dda/bn/default.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  mkCataclysm,
+  fetchFromGitHub,
+  sqlite,
+}:
+
+mkCataclysm (finalAttrs: {
+  pname = "cataclysm-bright-nights";
+  version = "0.8.0";
+
+  src = fetchFromGitHub {
+    owner = "cataclysmbnteam";
+    repo = "Cataclysm-BN";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-OKxYJKeSPGus9zbRsCbNIXx+qc27Ae/Se6oeFAGMHUY=";
+  };
+
+  versionFile = ''
+    build type: nixpkgs
+    build number: ${finalAttrs.version}
+    commit sha: ${finalAttrs.src.rev}
+    commit url: ${finalAttrs.src.resolvedUrl}
+  '';
+
+  postPatch = ''
+    # Remove broken symlinks
+    rm data/json/external_tileset/README.md
+    rm data/json/mapgen/lab/README.md
+
+    # Fix build failure since git is not used
+    echo "$versionFile" > VERSION.txt
+  '';
+
+  useCmake = true;
+
+  buildInputs = [
+    sqlite
+  ];
+
+  meta = {
+    homepage = "https://docs.cataclysmbn.org/";
+    changelog = "https://github.com/cataclysmbnteam/Cataclysm-BN/releases/tag/v${finalAttrs.version}";
+    description = "roguelike with sci-fi elements set in a post-apocalyptic world";
+  };
+})
diff --git a/pkgs/games/cataclysm-dda/default.nix b/pkgs/games/cataclysm-dda/default.nix
index b0b076646922..19fec80e7a80 100644
--- a/pkgs/games/cataclysm-dda/default.nix
+++ b/pkgs/games/cataclysm-dda/default.nix
@@ -9,6 +9,7 @@ lib.makeScope newScope (
     inherit (self) callPackage;
   in
   {
+    # Main game
     dark-days-ahead =
       (callPackage ./dda/stable.nix { })
       // (lib.optionalAttrs config.allowAliases {
@@ -23,10 +24,13 @@ lib.makeScope newScope (
         curses = lib.warnOnInstantiate "'cataclysm.dark-days-ahead-unstable.curses ' is now named 'cataclysm.dark-days-ahead-unstable'" self.dark-days-ahead-unstable;
       });
 
-    mkCataclysm = callPackage ./mkCataclysm.nix { };
-    pkgs = callPackage ./pkgs { };
+    # Forks
+    bright-nights = callPackage ./bn { };
 
+    # Utilities
+    mkCataclysm = callPackage ./mkCataclysm.nix { };
     wrapCDDA = _: throw "'cataclysm.wrapCDDA' should be accessed via 'cataclysm.$GAME.withMods'";
+    pkgs = callPackage ./pkgs { };
   }
   // lib.optionalAttrs config.allowAliases {
     buildMod = lib.warn "'cataclysm.buildMod' has been moved to 'cataclysm.pkgs.buildMod'" self.pkgs.buildMod;
