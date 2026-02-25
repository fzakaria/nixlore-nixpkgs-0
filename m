From: =?utf-8?q?Maciej_Kr=C3=BCger?= <mkg20001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] audio-mirroring: init at 0.1.0
Date: Wed, 25 Feb 2026 22:41:18 +0000
Message-ID: <494177.patch.5c6ff1111eed@nixpkgs.nixlore.dev>
In-Reply-To: <494177@nixpkgs.nixlore.dev>
References: <494177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494177/commits/5c6ff1111eede4b09cc437e46585cffd7fbb1479
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/audio-mirroring/package.nix | 62 +++++++++++++++++++++
 1 file changed, 62 insertions(+)
 create mode 100644 pkgs/by-name/au/audio-mirroring/package.nix

diff --git a/pkgs/by-name/au/audio-mirroring/package.nix b/pkgs/by-name/au/audio-mirroring/package.nix
new file mode 100644
index 000000000000..da613a692432
--- /dev/null
+++ b/pkgs/by-name/au/audio-mirroring/package.nix
@@ -0,0 +1,62 @@
+{
+  lib,
+  cargo,
+  desktop-file-utils,
+  fetchFromGitHub,
+  glib,
+  gtk4,
+  libadwaita,
+  meson,
+  ninja,
+  pipewire,
+  pkg-config,
+  rustPlatform,
+  rustc,
+  stdenv,
+  wrapGAppsHook4,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "audio-mirroring";
+  version = "0.1.0";
+
+  src = fetchFromGitHub {
+    owner = "mkg20001";
+    repo = "audio-mirroring";
+    tag = "v${version}";
+    hash = "sha256-GMgFrA8fxaB4W+FDkxfe++RBSChbh59RvWZZwmd/CRo=";
+  };
+
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit pname version src;
+    hash = "sha256-tTnrwtLw251aQaM2zUh/sS4MGlmRbZxFROgTRwo9ZlU=";
+  };
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+    rustPlatform.cargoSetupHook
+    cargo
+    rustc
+    rustPlatform.bindgenHook
+    wrapGAppsHook4
+  ];
+
+  buildInputs = [
+    desktop-file-utils
+    glib
+    gtk4
+    libadwaita
+    pipewire
+  ];
+
+  meta = with lib; {
+    description = "Audio Mirroring for Linux";
+    homepage = "https://github.com/mkg20001/audio-mirroring";
+    license = licenses.gpl3Only;
+    maintainers = with maintainers; [ mkg20001 ];
+    platforms = platforms.linux;
+    mainProgram = "audio-mirroring";
+  };
+}
