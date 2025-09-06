From: "PerchunPak" <git@perchun.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hidamari: init at 3.6
Date: Sat, 06 Sep 2025 19:22:57 +0000
Message-ID: <440747.patch.73b3fd345bd9@nixpkgs.nixlore.dev>
In-Reply-To: <440747@nixpkgs.nixlore.dev>
References: <440747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440747/commits/73b3fd345bd9ea86a43b5651c7c45eb206a1a41d
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hi/hidamari/package.nix | 81 ++++++++++++++++++++++++++++
 1 file changed, 81 insertions(+)
 create mode 100644 pkgs/by-name/hi/hidamari/package.nix

diff --git a/pkgs/by-name/hi/hidamari/package.nix b/pkgs/by-name/hi/hidamari/package.nix
new file mode 100644
index 000000000000..dedfbbd458b3
--- /dev/null
+++ b/pkgs/by-name/hi/hidamari/package.nix
@@ -0,0 +1,81 @@
+{
+  lib,
+  adwaita-icon-theme,
+  desktop-file-utils,
+  fetchFromGitHub,
+  ffmpeg,
+  gnome-desktop,
+  gobject-introspection,
+  libappindicator-gtk3,
+  libwnck,
+  mesa-demos,
+  meson,
+  ninja,
+  nix-update-script,
+  python3Packages,
+  vdpauinfo,
+  webkitgtk_4_1,
+  wrapGAppsHook3,
+  xdg-user-dirs,
+}:
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "hidamari";
+  version = "3.6";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "jeffshee";
+    repo = "hidamari";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-4hpznrnV1Mc2GVh2Oo4y6/M++YtEO3snHkfzP2kog50=";
+  };
+
+  pyproject = false;
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    wrapGAppsHook3
+    gobject-introspection
+    desktop-file-utils
+  ];
+
+  buildInputs = [
+    ffmpeg
+    gnome-desktop
+    libappindicator-gtk3
+    libwnck
+    mesa-demos
+    vdpauinfo
+    webkitgtk_4_1
+    xdg-user-dirs
+  ];
+
+  dependencies = with python3Packages; [
+    pillow
+    pydbus
+    pygobject3
+    python-vlc
+    requests
+    setproctitle
+    yt-dlp
+  ];
+
+  preFixup = ''
+    gappsWrapperArgs+=(
+      --prefix XDG_DATA_DIRS : "${adwaita-icon-theme}/share"
+    )
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Video wallpaper for Linux";
+    homepage = "https://github.com/jeffshee/hidamari";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ PerchunPak ];
+    mainProgram = "hidamari";
+    platforms = lib.platforms.linux;
+  };
+})
