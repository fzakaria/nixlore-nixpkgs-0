From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nocturne: init at 1.1.1
Date: Sun, 24 May 2026 15:07:16 +0000
Message-ID: <523642.patch.9eb740507b2f@nixpkgs.nixlore.dev>
In-Reply-To: <523642@nixpkgs.nixlore.dev>
References: <523642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523642/commits/9eb740507b2fcca8afb422d73423b906a66743d3
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: nix-init
(cherry picked from commit 0de7dbe1651fb62ca88727f8b110df40b8538499)
---
 pkgs/by-name/no/nocturne/package.nix | 96 ++++++++++++++++++++++++++++
 1 file changed, 96 insertions(+)
 create mode 100644 pkgs/by-name/no/nocturne/package.nix

diff --git a/pkgs/by-name/no/nocturne/package.nix b/pkgs/by-name/no/nocturne/package.nix
new file mode 100644
index 000000000000..1f79028abb75
--- /dev/null
+++ b/pkgs/by-name/no/nocturne/package.nix
@@ -0,0 +1,96 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  meson,
+  ninja,
+  blueprint-compiler,
+  wrapGAppsHook4,
+  gettext,
+  desktop-file-utils,
+  appstream,
+  glib,
+  glib-networking,
+  pkg-config,
+  cmake,
+  gtk4,
+  python3,
+  python3Packages,
+  libadwaita,
+  gobject-introspection,
+  libsecret,
+  gst_all_1,
+  xdg-user-dirs,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "nocturne";
+  version = "1.1.1";
+
+  src = fetchFromGitHub {
+    owner = "Jeffser";
+    repo = "Nocturne";
+    tag = finalAttrs.version;
+    hash = "sha256-7B9wtuxfsF6brtLkIEeWII4IvXwdJHnZ1Wr3uLfoqHU=";
+  };
+
+  __structuredAttrs = true;
+
+  dontUseCmakeConfigure = true;
+
+  strictDeps = true;
+  nativeBuildInputs = [
+    meson
+    ninja
+    blueprint-compiler
+    gobject-introspection
+    wrapGAppsHook4
+    gettext # for msgfmt
+    desktop-file-utils # for desktop-file-validate
+    appstream
+    glib
+    pkg-config
+    cmake
+    gtk4
+    python3
+  ];
+
+  buildInputs = [
+    gtk4
+    libadwaita
+    libsecret
+    python3
+    glib-networking
+    gst_all_1.gstreamer
+    gst_all_1.gst-plugins-base
+    gst_all_1.gst-plugins-good
+  ];
+
+  pythonDependencies = [
+    python3Packages.pygobject3
+    python3Packages.tinytag
+    python3Packages.requests
+    python3Packages.syncedlyrics
+    python3Packages.pycairo
+    python3Packages.colorthief
+    python3Packages.favicon
+    python3Packages.mpris-server
+    python3Packages.pillow
+  ];
+
+  preFixup = ''
+    gappsWrapperArgs+=(
+      --prefix PATH : ${lib.makeBinPath [ xdg-user-dirs ]}
+      --prefix PYTHONPATH : ${python3.pkgs.makePythonPath finalAttrs.pythonDependencies}
+    )
+  '';
+
+  meta = {
+    description = "Adwaita Music Player and Library Manager";
+    homepage = "https://jeffser.com/nocturne/";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ pbsds ];
+    mainProgram = "nocturne";
+    platforms = lib.platforms.linux;
+  };
+})
