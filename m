From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stamp: init at 0-unstable-2026-07-14
Date: Sat, 04 Jul 2026 12:13:51 +0000
Message-ID: <538354.patch.101865f667dd@nixpkgs.nixlore.dev>
In-Reply-To: <538354@nixpkgs.nixlore.dev>
References: <538354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538354/commits/101865f667ddbf595956d09b8a5670ac6a7b36bc
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stamp/package.nix | 66 +++++++++++++++++++++++++++++++
 1 file changed, 66 insertions(+)
 create mode 100644 pkgs/by-name/st/stamp/package.nix

diff --git a/pkgs/by-name/st/stamp/package.nix b/pkgs/by-name/st/stamp/package.nix
new file mode 100644
index 000000000000..fd889cef2035
--- /dev/null
+++ b/pkgs/by-name/st/stamp/package.nix
@@ -0,0 +1,66 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitLab,
+  desktop-file-utils,
+  libadwaita,
+  meson,
+  ninja,
+  pkg-config,
+  wrapGAppsHook4,
+  webkitgtk_6_0,
+  blueprint-compiler,
+  evolution-data-server-gtk4,
+  gst_all_1,
+  libportal-gtk4,
+  libpsl,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation {
+  pname = "stamp";
+  version = "0-unstable-2026-07-13";
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.gnome.org";
+    owner = "jbrummer";
+    repo = "stamp";
+    rev = "9bce220c9e094c4d616009ebc87499a68ffc14aa";
+    hash = "sha256-mplowqsBTT9ibLxD8pbaIeLSd1pindgXLSPKBjseul8=";
+  };
+
+  dontUseCmakeConfigure = true;
+
+  nativeBuildInputs = [
+    blueprint-compiler
+    desktop-file-utils
+    meson
+    ninja
+    pkg-config
+    wrapGAppsHook4
+  ];
+
+  buildInputs = [
+    evolution-data-server-gtk4
+    gst_all_1.gstreamer
+    libadwaita
+    libportal-gtk4
+    libpsl
+    webkitgtk_6_0
+  ];
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version=branch=main" ];
+  };
+
+  meta = {
+    description = "Modern GTK4 email client for the GNOME ecosystem";
+    homepage = "https://gitlab.gnome.org/jbrummer/stamp";
+    maintainers = with lib.maintainers; [ onny ];
+    license = with lib.licenses; [ gpl3Plus ];
+    platforms = lib.platforms.linux;
+    mainProgram = "stamp";
+  };
+}
