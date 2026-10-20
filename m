From: "August Deer" <august@augustdeer.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] smb1r: init at 1.1-stable
Date: Tue, 20 Oct 2026 23:47:18 +0000
Message-ID: <576597.patch.4ab5eccb5b29@nixpkgs.nixlore.dev>
In-Reply-To: <576597@nixpkgs.nixlore.dev>
References: <576597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576597/commits/4ab5eccb5b292fb11d222d6065678eff2547dab6
X-GitHub-Login: AugustDeer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

smb1r: fix unnecessary autoPatchelfHook

smb1r: fix incorrectly formatted meta.sourceProvenance

smb1r: fix missing __structuredAttrs and strictDeps
---
 pkgs/by-name/sm/smb1r/package.nix | 103 ++++++++++++++++++++++++++++++
 1 file changed, 103 insertions(+)
 create mode 100644 pkgs/by-name/sm/smb1r/package.nix

diff --git a/pkgs/by-name/sm/smb1r/package.nix b/pkgs/by-name/sm/smb1r/package.nix
new file mode 100644
index 000000000000..e8c82c2669ee
--- /dev/null
+++ b/pkgs/by-name/sm/smb1r/package.nix
@@ -0,0 +1,103 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+
+  writableTmpDirAsHomeHook,
+  copyDesktopItems,
+  makeDesktopItem,
+
+  godotPackages_4_6,
+
+  nix-update-script,
+}:
+let
+  inherit (godotPackages_4_6) godot export-template;
+  preset = if stdenv.hostPlatform.isLinux then "Linux x86" else throw "unsupported platform";
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "smb1r";
+  version = "1.1-stable";
+
+  src = fetchFromGitHub {
+    owner = "JHDev2006";
+    repo = "Super-Mario-Bros.-Remastered-Public";
+    tag = finalAttrs.version;
+    hash = "sha256-2js1i2hQRw9ZNkj7587EZzVOt3ylOVW3WOpIEA/72Fk=";
+  };
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    writableTmpDirAsHomeHook
+    copyDesktopItems
+    godot
+  ];
+
+  inherit (godot) buildInputs;
+
+  buildPhase = ''
+    runHook preBuild
+
+    mkdir -p $HOME/.local/share/godot
+    ln -s ${export-template}/share/godot/export_templates $HOME/.local/share/godot
+
+    mkdir -p $out/share/smb1r
+    godot --headless --export-release "${preset}" $out/share/smb1r/smb1r
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin
+    ln -s $out/share/smb1r/smb1r $out/bin
+
+    install -Dm444 icon.png $out/share/icons/hicolor/256x256/apps/smb1r.png
+    install -Dm444 icon32.png $out/share/icons/hicolor/32x32/apps/smb1r.png
+
+    runHook postInstall
+  '';
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "smb1r";
+      desktopName = "Super Mario Bros. Remastered";
+      comment = "Remake / Celebration of the original 'Super Mario Bros.' games";
+      exec = "smb1r";
+      icon = "smb1r";
+      categories = [
+        "Game"
+        "ActionGame"
+      ];
+      keywords = [
+        "Mario"
+        "Bros"
+        "Remastered"
+        "Remake"
+        "Godot"
+      ];
+    })
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Remake / Celebration of the original 'Super Mario Bros.' games";
+    longDescription = ''
+      A Remake / Celebration of the original 'Super Mario Bros.' games. Features new
+      levels, custom modes, new characters, alongside a full level editor / custom
+      level system!
+
+      Requires an original SMB1 NES ROM to play.
+    '';
+    homepage = "https://github.com/JHDev2006/Super-Mario-Bros.-Remastered-Public";
+    downloadPage = "https://github.com/JHDev2006/Super-Mario-Bros.-Remastered-Public/releases";
+    license = lib.licenses.gpl3Only;
+    sourceProvenance = [ lib.sourceTypes.fromSource ];
+    platforms = [ "x86_64-linux" ];
+    maintainers = with lib.maintainers; [ AugustDeer ];
+  };
+})
