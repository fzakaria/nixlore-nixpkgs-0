From: "Joaqim Planstedt" <mail@joaqim.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] ntfyr: init at 0.5.3
Date: Sat, 25 Apr 2026 17:44:12 +0000
Message-ID: <513415.patch.392a547863d4@nixpkgs.nixlore.dev>
In-Reply-To: <513415@nixpkgs.nixlore.dev>
References: <513415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513415/commits/392a547863d4b8a5958603a1116b4f271904c29c
X-GitHub-Login: Joaqim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (model claude-opus-4-7)
---
 pkgs/by-name/nt/ntfyr/package.nix | 78 +++++++++++++++++++++++++++++++
 1 file changed, 78 insertions(+)
 create mode 100644 pkgs/by-name/nt/ntfyr/package.nix

diff --git a/pkgs/by-name/nt/ntfyr/package.nix b/pkgs/by-name/nt/ntfyr/package.nix
new file mode 100644
index 000000000000..b6140e3ba3d8
--- /dev/null
+++ b/pkgs/by-name/nt/ntfyr/package.nix
@@ -0,0 +1,78 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  rustPlatform,
+  cargo,
+  rustc,
+  meson,
+  ninja,
+  pkg-config,
+  wrapGAppsHook4,
+  desktop-file-utils,
+  appstream,
+  glib,
+  gtk4,
+  gtksourceview5,
+  nix-update-script,
+  blueprint-compiler,
+  libadwaita,
+  sqlite,
+}:
+let
+  pname = "ntfyr";
+
+  version = "0.5.3";
+
+  src = fetchFromGitHub {
+    owner = "tobagin";
+    repo = "Ntfyr";
+    tag = "v${version}";
+    hash = "sha256-ZuBcHhcwP7posuAYhsWmhYWgXxZ+oLFtLTSj2NctVso=";
+  };
+in
+stdenv.mkDerivation {
+  inherit pname version src;
+
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit pname version src;
+    hash = "sha256-ch4fKWH2dw1eGBvJcP6JOYu34DFLXXkbhju2KNDgHzw=";
+  };
+
+  nativeBuildInputs = [
+    appstream
+    blueprint-compiler
+    cargo
+    desktop-file-utils
+    meson
+    ninja
+    pkg-config
+    rustPlatform.cargoSetupHook
+    rustc
+    wrapGAppsHook4
+  ];
+
+  buildInputs = [
+    glib
+    gtk4
+    gtksourceview5
+    libadwaita
+    sqlite
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Linux desktop client for ntfy.sh with GTK4";
+    longDescription = ''
+      Ntfyr is a native Linux client for ntfy.sh, providing desktop
+      notifications via a GTK4 interface. It supports subscribing to
+      ntfy.sh topics as well as self-hosted ntfy server instances.
+    '';
+    homepage = "https://github.com/tobagin/Ntfyr";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ joaqim ];
+    mainProgram = "ntfyr";
+    platforms = lib.platforms.linux;
+  };
+}
