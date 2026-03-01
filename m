From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ewm: init at 0-unstable-2026-03-01
Date: Sun, 01 Mar 2026 23:10:10 +0000
Message-ID: <495639.patch.8dc308b06124@nixpkgs.nixlore.dev>
In-Reply-To: <495639@nixpkgs.nixlore.dev>
References: <495639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495639/commits/8dc308b06124b7577eaa9ea1da3ca9472ff2fb0a
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ew/ewm/package.nix | 75 +++++++++++++++++++++++++++++++++
 1 file changed, 75 insertions(+)
 create mode 100644 pkgs/by-name/ew/ewm/package.nix

diff --git a/pkgs/by-name/ew/ewm/package.nix b/pkgs/by-name/ew/ewm/package.nix
new file mode 100644
index 000000000000..7e19b42cbb6b
--- /dev/null
+++ b/pkgs/by-name/ew/ewm/package.nix
@@ -0,0 +1,75 @@
+{
+  fetchFromGitea,
+  glib,
+  lib,
+  libgbm,
+  libinput,
+  libxkbcommon,
+  nix-update-script,
+  pkg-config,
+  rustPlatform,
+  seatd,
+  udev,
+  wayland,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "ewm";
+  version = "0-unstable-2026-03-01";
+
+  src = fetchFromGitea {
+    domain = "codeberg.org";
+    owner = "ezemtsov";
+    repo = "ewm";
+    rev = "43f6b5ec82b336aef1acf0f78a016ba909a62b4d";
+    hash = "sha256-QBT0N9ozw5RkJxp8H23p4hoJSP19IQoR+85WC8rTcyI=";
+  };
+
+  cargoHash = "sha256-w34yg6xjG1nBUK2UZBJ+lCqqluCRgDTnoUgbtNLtd4Y=";
+
+  sourceRoot = "source/compositor";
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [
+    glib
+    libgbm
+    libinput
+    libxkbcommon
+    seatd
+    udev
+    wayland
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Emacs Wayland Manager";
+    longDescription = ''
+      EWM is a Wayland compositor that runs inside Emacs.  Wayland
+      applications appear as Emacs buffers, letting you switch between
+      code and apps with `C-x b`, organize windows with your familiar
+      Emacs commands, and keep everything responsive even when Emacs
+      is busy evaluating.
+
+      The compositor runs as a separate thread within Emacs (via a
+      dynamic module), so applications never freeze waiting for Elisp
+      evaluation.
+
+      ```
+      ┌─ Emacs Process ────────────────────────────────────────────┐
+      │  Main Thread: Elisp execution                              │
+      │       ↑↓ shared memory, mutex-protected                    │
+      │  Compositor Thread: Smithay (Rust dynamic module)          │
+      │       ↑↓                                                   │
+      │  Render Thread: DRM/GPU                                    │
+      └────────────────────────────────────────────────────────────┘
+      ```
+    '';
+    homepage = "https://codeberg.org/ezemtsov/ewm";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ yiyu ];
+    mainProgram = "ewm";
+    platforms = lib.platforms.all;
+  };
+})
