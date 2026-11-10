From: "zimward" <zimward@zimward.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] _4d-minesweeper: drop this package is not maintained and upstream is archived
Date: Tue, 10 Nov 2026 22:41:48 +0000
Message-ID: <586442.patch.0421735ed87d@nixpkgs.nixlore.dev>
In-Reply-To: <586442@nixpkgs.nixlore.dev>
References: <586442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586442/commits/0421735ed87d18f42fa216e3a0e8f065be611d3b
X-GitHub-Login: zimward
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/_4/_4d-minesweeper/package.nix | 90 ---------------------
 pkgs/top-level/aliases.nix                  |  1 +
 2 files changed, 1 insertion(+), 90 deletions(-)
 delete mode 100644 pkgs/by-name/_4/_4d-minesweeper/package.nix

diff --git a/pkgs/by-name/_4/_4d-minesweeper/package.nix b/pkgs/by-name/_4/_4d-minesweeper/package.nix
deleted file mode 100644
index ad9e71aae8b0..000000000000
--- a/pkgs/by-name/_4/_4d-minesweeper/package.nix
+++ /dev/null
@@ -1,90 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  stdenv,
-  unzip,
-  alsa-lib,
-  gcc-unwrapped,
-  git,
-  godot3-export-templates,
-  godot3-headless,
-  libGLU,
-  libx11,
-  libxcursor,
-  libxext,
-  libxfixes,
-  libxi,
-  libxinerama,
-  libxrandr,
-  libxrender,
-  libglvnd,
-  libpulseaudio,
-  zlib,
-}:
-
-stdenv.mkDerivation {
-  pname = "4d-minesweeper";
-  version = "2.0";
-
-  src = fetchFromGitHub {
-    owner = "Alzager";
-    repo = "4D-Minesweeper-Archived";
-    rev = "db176d8aa5981a597bbae6a1a74aeebf0f376df4";
-    hash = "sha256-A5QKqCo9TTdzmK13WRSAfkrkeUqHc4yQCzy4ZZ9uX2M=";
-  };
-
-  nativeBuildInputs = [
-    godot3-headless
-    unzip
-  ];
-
-  buildInputs = [
-    alsa-lib
-    gcc-unwrapped.lib
-    git
-    libGLU
-    libx11
-    libxcursor
-    libxext
-    libxfixes
-    libxi
-    libxinerama
-    libxrandr
-    libxrender
-    libglvnd
-    libpulseaudio
-    zlib
-  ];
-
-  buildPhase = ''
-    runHook preBuild
-
-    # Cannot create file '/homeless-shelter/.config/godot/projects/...'
-    export HOME=$TMPDIR
-
-    # Link the export-templates to the expected location. The --export commands
-    # expects the template-file at .../templates/3.2.3.stable/linux_x11_64_release
-    # with 3.2.3 being the version of godot.
-    mkdir -p $HOME/.local/share/godot
-    ln -s ${godot3-export-templates}/share/godot/templates $HOME/.local/share/godot
-
-    mkdir -p $out/bin/
-    cd source/
-    godot3-headless --export "Linux/X11" $out/bin/4d-minesweeper
-
-    runHook postBuild
-  '';
-
-  dontInstall = true;
-  dontFixup = true;
-  dontStrip = true;
-
-  meta = {
-    homepage = "https://github.com/Alzager/4D-Minesweeper-Archived";
-    description = "4D Minesweeper game written in Godot";
-    license = lib.licenses.mpl20;
-    platforms = lib.platforms.linux;
-    maintainers = [ ];
-    mainProgram = "4d-minesweeper";
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 1069d3d780e7..09cfa4c40585 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -265,6 +265,7 @@ mapAliases {
 
   _0verkill = throw "'_0verkill' has been removed due to lack of maintenance"; # Added 2025-08-27
   _1password = throw "'_1password' has been renamed to/replaced by '_1password-cli'"; # Converted to throw 2025-10-27
+  _4d-minesweeper = throw "'_4d-minesweeper' has been removed due to a lack of maintenance and upstream being archived"; # Added 2026-11-15
   _9pfs = throw "'9pfs' was removed as it is unmaintained and depends on fuse2, which is deprecated";
   _86Box = warnAlias "'_86Box' has been renamed to '_86box'" _86box; # Added 2026-02-08
   _86Box-with-roms = warnAlias "'_86Box-with-roms' has been renamed to '_86box-with-roms'" _86box-with-roms; # Added 2026-02-08
