From: "OliMoli" <olimoli@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] bezel: 1.0.0 -> 1.1.0
Date: Wed, 24 Jun 2026 05:38:33 +0000
Message-ID: <534821.patch.adca85a3cf9a@nixpkgs.nixlore.dev>
In-Reply-To: <534821@nixpkgs.nixlore.dev>
References: <534821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534821/commits/adca85a3cf9af28394e78b62f888dfe19d82c2bc
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/be/bezel/package.nix | 53 ++++++++++++++++++++++++-------
 1 file changed, 41 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/be/bezel/package.nix b/pkgs/by-name/be/bezel/package.nix
index 9d68a229fb84..bc24ad6b483a 100644
--- a/pkgs/by-name/be/bezel/package.nix
+++ b/pkgs/by-name/be/bezel/package.nix
@@ -2,50 +2,79 @@
   lib,
   fetchFromGitHub,
   rustPlatform,
+  coreutils,
+  gawk,
+  libnotify,
+  makeBinaryWrapper,
   pkg-config,
+  python3Minimal,
   udev,
-  runtimeShellPackage,
-  libnotify,
   nix-update-script,
+  runtimeShellPackage,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "bezel";
-  version = "1.0.0";
+  version = "1.1.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "Indra55";
     repo = "bezel";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-6pItHoEZCJi7Zo89HGzLNqNX+JzM69xBaZbuB3vrPDI=";
+    hash = "sha256-DPIiyIMaDtBmMZeOMzsreQ95Lv66E10j+LFF0p7qAZE=";
   };
 
-  cargoHash = "sha256-pClznWnPGJyP2j4Pn8M7dwtBgUXrA42GYvT54YSzXWE=";
+  cargoHash = "sha256-/vNJ+3tN1NgPsVM6e2nBDiDGU611CPK7Wd6cPBoP8+0=";
 
-  nativeBuildInputs = [ pkg-config ];
+  nativeBuildInputs = [
+    makeBinaryWrapper
+    pkg-config
+  ];
   buildInputs = [ udev ];
 
+  # The OSD backend name is also matched as "notify-send", so only patch the spawned program
   postPatch = ''
     substituteInPlace src/dispatcher.rs \
       --replace-fail '"sh"' '"${lib.getExe' runtimeShellPackage "sh"}"' \
-      --replace-fail '"notify-send"' '"${lib.getExe' libnotify "notify-send"}"'
+      --replace-fail 'Command::new("notify-send")' 'Command::new("${lib.getExe' libnotify "notify-send"}")'
   '';
 
   postInstall = ''
-    install -Dm644 config.toml.example \
-      $out/share/doc/bezel/config.toml.example
+    install -Dm755 onboard.sh $out/bin/bezel-onboard
+    substituteInPlace $out/bin/bezel-onboard \
+      --replace-fail '#!/usr/bin/env bash' '#!${lib.getExe' runtimeShellPackage "bash"}'
+    wrapProgram $out/bin/bezel-onboard \
+      --prefix PATH : ${
+        lib.makeBinPath [
+          coreutils
+          gawk
+          python3Minimal
+        ]
+      }
+
+    install -Dm644 config.toml.example -t $out/share/bezel
   '';
 
   passthru.updateScript = nix-update-script { };
 
   meta = {
-    description = "Linux daemon for configurable trackpad edge gestures";
-    homepage = "https://github.com/Indra55/bezel";
+    description = "Per-edge-zone trackpad gesture daemon";
+    longDescription = ''
+      Bezel is a daemon that provides customizable trackpad edge
+      gestures.  It intercepts raw trackpad inputs via `evdev` and
+      dispatches shell commands based on directional swipes or taps
+      along the edges (zones) of your trackpad.
+    '';
     changelog = "https://github.com/Indra55/bezel/releases/tag/v${finalAttrs.version}";
+    homepage = "https://github.com/Indra55/bezel";
     license = lib.licenses.gpl3Plus;
-    maintainers = [ lib.maintainers.Indra55 ];
     mainProgram = "bezel";
+    maintainers = with lib.maintainers; [
+      Indra55
+      olimoli
+      yiyu
+    ];
     platforms = lib.platforms.linux;
   };
 })
