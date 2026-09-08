From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] solitaire: init at 51
Date: Tue, 08 Sep 2026 19:57:08 +0000
Message-ID: <561402.patch.1c51eee688fc@nixpkgs.nixlore.dev>
In-Reply-To: <561402@nixpkgs.nixlore.dev>
References: <561402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561402/commits/1c51eee688fcb60141b5ba0d14ebd2637cd4481a
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/solitaire/package.nix | 79 +++++++++++++++++++++++++++
 1 file changed, 79 insertions(+)
 create mode 100644 pkgs/by-name/so/solitaire/package.nix

diff --git a/pkgs/by-name/so/solitaire/package.nix b/pkgs/by-name/so/solitaire/package.nix
new file mode 100644
index 000000000000..432381022350
--- /dev/null
+++ b/pkgs/by-name/so/solitaire/package.nix
@@ -0,0 +1,79 @@
+{
+  adwaita-icon-theme,
+  blueprint-compiler,
+  cargo,
+  desktop-file-utils,
+  fetchFromGitLab,
+  glib,
+  gtk4,
+  lib,
+  libadwaita,
+  libxml2,
+  meson,
+  ninja,
+  pkg-config,
+  rustc,
+  rustPlatform,
+  stdenv,
+  vala,
+  wrapGAppsHook4,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "solitaire";
+  version = "51.0";
+
+  src = fetchFromGitLab {
+    domain = "gitlab.gnome.org";
+    owner = "wwarner";
+    repo = "Solitaire";
+    tag = finalAttrs.version;
+    hash = "sha256-0AYXslQ/W7LojHiVOQvKUynx68rordHNBS4UAyN5o8w=";
+  };
+
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit (finalAttrs) pname version src;
+    hash = "sha256-xj4k6F81ZjjshOJODhEJL83+CvMfQ2CI0SOvaPNbabU=";
+  };
+
+  nativeBuildInputs = [
+    blueprint-compiler
+    cargo
+    desktop-file-utils # update-desktop-database
+    meson
+    ninja
+    pkg-config
+    rustc
+    rustPlatform.cargoSetupHook
+    vala
+    wrapGAppsHook4
+  ];
+
+  buildInputs = [
+    adwaita-icon-theme
+    glib
+    gtk4
+    libadwaita
+    libxml2
+  ];
+
+  mesonBuildType = "release";
+
+  # Icons aren't wrapped correctly by default
+  preFixup = ''
+    gappsWrapperArgs+=(--prefix XDG_DATA_DIRS : "${adwaita-icon-theme}/share")
+  '';
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  meta = {
+    changelog = "https://gitlab.gnome.org/wwarner/Solitaire/-/blob/${finalAttrs.src.tag}/NEWS";
+    description = "Solitaire for your Linux desktop";
+    homepage = "https://gitlab.gnome.org/wwarner/Solitaire";
+    license = lib.licenses.gpl3Plus;
+    mainProgram = "solitaire";
+    maintainers = with lib.maintainers; [ hythera ];
+    platforms = lib.platforms.linux;
+  };
+})
