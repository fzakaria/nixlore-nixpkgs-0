From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] avrdudess: drop
Date: Sun, 13 Sep 2026 20:19:22 +0000
Message-ID: <563002.patch.72bf1f99592a@nixpkgs.nixlore.dev>
In-Reply-To: <563002@nixpkgs.nixlore.dev>
References: <563002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563002/commits/72bf1f99592a4dc36cbc284a2428d820554a7f51
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/av/avrdudess/package.nix | 70 ---------------------------
 pkgs/top-level/aliases.nix            |  1 +
 2 files changed, 1 insertion(+), 70 deletions(-)
 delete mode 100644 pkgs/by-name/av/avrdudess/package.nix

diff --git a/pkgs/by-name/av/avrdudess/package.nix b/pkgs/by-name/av/avrdudess/package.nix
deleted file mode 100644
index d6a67c85402b..000000000000
--- a/pkgs/by-name/av/avrdudess/package.nix
+++ /dev/null
@@ -1,70 +0,0 @@
-{
-  lib,
-  stdenv,
-  runtimeShell,
-  fetchurl,
-  unzip,
-  mono,
-  avrdude,
-  gtk2,
-  xdg-utils,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "avrdudess";
-  version = "2.20";
-
-  src = fetchurl {
-    url = "https://github.com/ZakKemble/AVRDUDESS/releases/download/v${finalAttrs.version}/AVRDUDESS-${finalAttrs.version}-portable.zip";
-    hash = "sha256-t89iSLjbb7eIQIwB0oEXhNHnzpTEHJhS0P53kOVJ3qY=";
-  };
-
-  nativeBuildInputs = [ unzip ];
-
-  dontUnpack = true;
-  dontInstall = true;
-
-  buildPhase = ''
-    runHook preBuild
-
-    mkdir -p "$out/avrdudess"
-    mkdir -p "$out/bin"
-
-    unzip "$src" -d "$out/avrdudess"
-
-    cat >> "$out/bin/avrdudess" << __EOF__
-    #!${runtimeShell}
-    export LD_LIBRARY_PATH="${
-      lib.makeLibraryPath [
-        gtk2
-        mono
-      ]
-    }"
-    # We need PATH from user env for xdg-open to find its tools, which
-    # typically depend on the currently running desktop environment.
-    export PATH="\$PATH:${
-      lib.makeBinPath [
-        avrdude
-        xdg-utils
-      ]
-    }"
-
-    # avrdudess must have its resource files in its current working directory
-    cd $out/avrdudess && exec ${mono}/bin/mono "$out/avrdudess/avrdudess.exe" "\$@"
-    __EOF__
-
-    chmod a+x "$out/bin/"*
-
-    runHook postBuild
-  '';
-
-  meta = {
-    description = "GUI for AVRDUDE (AVR microcontroller programmer)";
-    homepage = "https://blog.zakkemble.net/avrdudess-a-gui-for-avrdude/";
-    changelog = "https://github.com/ZakKemble/AVRDUDESS/blob/v${finalAttrs.version}/Changelog.txt";
-    license = lib.licenses.gpl3;
-    platforms = lib.platforms.linux;
-    maintainers = [ lib.maintainers.bjornfor ];
-    mainProgram = "avrdudess";
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 97c00cce4d15..80837e69f312 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -375,6 +375,7 @@ mapAliases {
   av-98 = throw "'av-98' has been removed because it has been broken since at least November 2024."; # Added 2025-10-03
   avocode = throw "'avocode' has been removed as it was sunset in October 2023"; # Added 2026-05-27
   avr-sim = throw "'avr-sim' has been removed as it was broken and unmaintained. Possible alternatives are 'simavr', SimulAVR and AVRStudio."; # Added 2025-05-31
+  avrdudess = throw "'avrdudess' has been removed as it relies on gtk2"; # Added 2026-09-13
   awesome-4-0 = throw "'awesome-4-0' has been renamed to/replaced by 'awesome'"; # Converted to throw 2025-10-27
   awf = throw "'awf' has been removed as the upstream project was archived in 2021"; # Added 2025-10-03
   aws-shell = throw "'aws-shell' has been removed because it is unmaintained upstream"; # Added 2026-01-18
