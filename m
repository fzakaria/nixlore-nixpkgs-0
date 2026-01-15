From: =?utf-8?q?Pablo_G=C3=B3mez?= <pablogomez@pablogomez.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] voxtype: init at 0.4.14
Date: Thu, 15 Jan 2026 10:50:52 +0000
Message-ID: <480335.patch.bc03c13113aa@nixpkgs.nixlore.dev>
In-Reply-To: <480335@nixpkgs.nixlore.dev>
References: <480335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480335/commits/bc03c13113aa2d7b96379d2e9a7ec614d7473b33
X-GitHub-Login: pblgomez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vo/voxtype/package.nix | 79 +++++++++++++++++++++++++++++
 1 file changed, 79 insertions(+)
 create mode 100644 pkgs/by-name/vo/voxtype/package.nix

diff --git a/pkgs/by-name/vo/voxtype/package.nix b/pkgs/by-name/vo/voxtype/package.nix
new file mode 100644
index 000000000000..8209571a59c3
--- /dev/null
+++ b/pkgs/by-name/vo/voxtype/package.nix
@@ -0,0 +1,79 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  nix-update-script,
+  pkg-config,
+  cmake,
+  git,
+  alsa-lib,
+  libclang,
+  makeWrapper,
+  wtype,
+  wl-clipboard,
+  ydotool,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "voxtype";
+  version = "0.4.14";
+
+  src = fetchFromGitHub {
+    owner = "peteonrails";
+    repo = "voxtype";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-8H3tohZcFbech1VOg3EP9iXDLh3aZR2mkLdVsPLYu7A=";
+  };
+
+  cargoHash = "sha256-9KImGiaVzBPp6kVVCwbdoK/yULS17+eNq6+tl7i1vBQ=";
+
+  nativeBuildInputs = [
+    pkg-config
+    cmake
+    git
+    makeWrapper
+  ];
+
+  buildInputs = [
+    alsa-lib
+  ];
+
+  env = {
+    LIBCLANG_PATH = "${libclang.lib}/lib";
+    VOXTYPE_GEN_MANPAGES = "1";
+  };
+
+  postInstall = ''
+    wrapProgram $out/bin/voxtype \
+      --prefix PATH : ${
+        lib.makeBinPath [
+          wtype
+          wl-clipboard
+          ydotool
+        ]
+      }
+
+    mandir=$(find target -path '*/build/voxtype-*/out/man' -type d | head -1)
+    if [ -n "$mandir" ] && [ -d "$mandir" ]; then
+      install -Dm644 "$mandir"/*.1 -t $out/share/man/man1/
+    fi
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Push-to-talk voice-to-text for Wayland and X11 using local AI models via whisper.cpp";
+    longDescription = ''
+      Voxtype is a push-to-talk voice-to-text application specifically designed
+      for Linux desktops. It uses whisper.cpp for offline speech recognition
+      and supports both Wayland and X11 desktops including GNOME, KDE, Sway,
+      Hyprland, and River.
+    '';
+    homepage = "https://github.com/peteonrails/voxtype";
+    changelog = "https://github.com/peteonrails/voxtype/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ pblgomez ];
+    platforms = lib.platforms.linux;
+    mainProgram = "voxtype";
+  };
+})
