From: "Leah Amelia Chen" <hi@pluie.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bella: init at 0.1.3
Date: Fri, 31 Oct 2025 00:02:28 +0000
Message-ID: <457124.patch.c1a91c788e57@nixpkgs.nixlore.dev>
In-Reply-To: <457124@nixpkgs.nixlore.dev>
References: <457124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457124/commits/c1a91c788e57d164bfcd0565e6bb5119bbfe8837
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/be/bella/package.nix | 70 +++++++++++++++++++++++++++++++
 1 file changed, 70 insertions(+)
 create mode 100644 pkgs/by-name/be/bella/package.nix

diff --git a/pkgs/by-name/be/bella/package.nix b/pkgs/by-name/be/bella/package.nix
new file mode 100644
index 000000000000..ce363020da48
--- /dev/null
+++ b/pkgs/by-name/be/bella/package.nix
@@ -0,0 +1,70 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  pkg-config,
+  desktop-file-utils,
+  appstream-glib,
+  gjs,
+  glib,
+  gobject-introspection,
+  gtk4,
+  libadwaita,
+  libportal,
+  meson,
+  ninja,
+  wrapGAppsHook4,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "bella";
+  version = "0.1.3";
+
+  src = fetchFromGitHub {
+    owner = "josephmawa";
+    repo = "Bella";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-JSzgh56Ph8LjVY2uPfu1tacdr7BBbBzRfdWtcTRga7I=";
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    pkg-config
+    desktop-file-utils # `desktop-file-validate`, `update-desktop-database`
+    appstream-glib # `appstream-util`
+    gjs
+    glib # `glib-compile-schemas`
+    gobject-introspection
+    gtk4 # `gtk4-update-icon-cache`
+    meson
+    ninja
+    wrapGAppsHook4
+  ];
+
+  buildInputs = [
+    libadwaita
+    libportal
+  ];
+
+  # GJS uses argv[0] to find gresource files, and wrappers will cause that mechanism to fail.
+  # Manually overriding the entrypoint name should do the job.
+  #
+  # - https://gitlab.gnome.org/GNOME/gjs/-/blob/6aca7b50785fa1638f144b17060870d721e3f65a/modules/script/package.js#L159
+  # - https://gitlab.gnome.org/GNOME/gjs/-/blob/6aca7b50785fa1638f144b17060870d721e3f65a/modules/script/package.js#L37
+  preFixup = ''
+    sed -i "1 a imports.package._findEffectiveEntryPointName = () => 'io.github.josephmawa.Bella';" $out/bin/io.github.josephmawa.Bella
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Simple eye dropper and color picker";
+    homepage = "https://github.com/josephmawa/Bella";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ pluiedev ];
+    mainProgram = "io.github.josephmawa.Bella";
+    platforms = lib.lists.intersectLists lib.platforms.linux gjs.meta.platforms;
+  };
+})
