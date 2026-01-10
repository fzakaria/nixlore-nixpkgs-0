From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] constrict: init at 25.12.1
Date: Sat, 10 Jan 2026 02:01:22 +0000
Message-ID: <478601.patch.6f56b0ae1783@nixpkgs.nixlore.dev>
In-Reply-To: <478601@nixpkgs.nixlore.dev>
References: <478601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478601/commits/6f56b0ae1783d2c43f7717fc6fc8ac68a1bf5f72
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/constrict/package.nix | 77 +++++++++++++++++++++++++++
 1 file changed, 77 insertions(+)
 create mode 100644 pkgs/by-name/co/constrict/package.nix

diff --git a/pkgs/by-name/co/constrict/package.nix b/pkgs/by-name/co/constrict/package.nix
new file mode 100644
index 000000000000..8df59d9f2d9c
--- /dev/null
+++ b/pkgs/by-name/co/constrict/package.nix
@@ -0,0 +1,77 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  meson,
+  ninja,
+  pkg-config,
+  blueprint-compiler,
+  gobject-introspection,
+  wrapGAppsHook4,
+  desktop-file-utils,
+  libadwaita,
+  libglycin,
+  libva-utils,
+  ffmpeg,
+  gst-thumbnailers,
+  glycin-loaders,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "constrict";
+  version = "25.12.1";
+  pyproject = false; # Built with meson
+
+  src = fetchFromGitHub {
+    owner = "Wartybix";
+    repo = "Constrict";
+    tag = finalAttrs.version;
+    hash = "sha256-ZSiBlejNFakz+/3qj3n+ekB5l9JOk3MiQ8PRZOdxtLQ=";
+  };
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+    blueprint-compiler
+    gobject-introspection
+    wrapGAppsHook4
+    desktop-file-utils
+  ];
+
+  buildInputs = [
+    libadwaita
+    libglycin
+  ];
+
+  dependencies = [
+    python3Packages.pygobject3
+  ];
+
+  # Search for use of subprocess
+  runtimeDeps = [
+    libva-utils
+    ffmpeg
+    gst-thumbnailers
+  ];
+
+  dontWrapGApps = true;
+
+  preFixup = ''
+    makeWrapperArgs+=(
+      ''${gappsWrapperArgs[@]}
+      --prefix XDG_DATA_DIRS : "${glycin-loaders}/share"
+      --prefix PATH : ${lib.makeBinPath finalAttrs.runtimeDeps}
+    )
+  '';
+
+  meta = {
+    description = "Compresses your videos to your chosen file size";
+    homepage = "https://github.com/Wartybix/Constrict";
+    changelog = "https://github.com/Wartybix/Constrict/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.gpl3Plus;
+    mainProgram = "constrict";
+    teams = [ lib.teams.gnome-circle ];
+    platforms = lib.platforms.linux;
+  };
+})
