From: "Jan-Niklas Burfeind" <git@aiyionpri.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bobby: init at 50.0.2
Date: Wed, 24 Jun 2026 16:59:23 +0000
Message-ID: <535015.patch.16561d96e924@nixpkgs.nixlore.dev>
In-Reply-To: <535015@nixpkgs.nixlore.dev>
References: <535015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535015/commits/16561d96e92406d1e5d11de6c51afc7970d17a00
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 08cae25447efe017c10797550af7894de9ffd7bb)
---
 pkgs/by-name/bo/bobby/package.nix | 84 +++++++++++++++++++++++++++++++
 1 file changed, 84 insertions(+)
 create mode 100644 pkgs/by-name/bo/bobby/package.nix

diff --git a/pkgs/by-name/bo/bobby/package.nix b/pkgs/by-name/bo/bobby/package.nix
new file mode 100644
index 000000000000..5b61c8e5ffb9
--- /dev/null
+++ b/pkgs/by-name/bo/bobby/package.nix
@@ -0,0 +1,84 @@
+{
+  cargo,
+  desktop-file-utils,
+  fetchFromGitHub,
+  glib,
+  gtk4,
+  lib,
+  libadwaita,
+  meson,
+  ninja,
+  nix-update-script,
+  pkg-config,
+  rustc,
+  rustPlatform,
+  sqlite,
+  stdenv,
+  wrapGAppsHook4,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "bobby";
+  version = "50.0.2";
+
+  src = fetchFromGitHub {
+    owner = "hbons";
+    repo = "bobby";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-/N7CmzPwUdGkHIZujCGW3LvsGM6DdXrcm2kH6XlVGDA=";
+  };
+
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit (finalAttrs) pname version src;
+    hash = "sha256-TT3ceAy44sfyKZ7wmH3C4nj5TyfiJlu4vBWAaGs+pGg=";
+  };
+
+  buildInputs = [
+    glib
+    gtk4
+    libadwaita
+    sqlite
+  ];
+
+  # favor sqlite from nixpkgs instead of a vendored variant in rusqlite
+  postPatch = ''
+    substituteInPlace Cargo.toml \
+      --replace-fail ', features = ["bundled"]' ""
+  '';
+
+  nativeBuildInputs = [
+    cargo
+    desktop-file-utils # for `update-desktop-database`
+    gtk4 # for `gtk-update-icon-cache`
+    meson
+    ninja
+    pkg-config
+    rustc
+    rustPlatform.cargoSetupHook
+    wrapGAppsHook4 # fix error: GLib-GIO-ERROR **: No GSettings schemas are installed on the system
+  ];
+
+  mesonCheckFlags = [
+    "--print-errorlogs"
+  ];
+
+  doCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  meta = {
+    changelog = "https://github.com/hbons/Bobby/blob/${finalAttrs.src.tag}/data/studio.planetpeanut.Bobby.metainfo.xml";
+    description = "Browse SQLite files";
+    donationPage = "https://planetpeanut.studio/sponsors";
+    homepage = "https://apps.gnome.org/Bobby/";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [
+      aiyion
+    ];
+    teams = [ lib.teams.gnome-circle ];
+    mainProgram = "bobby";
+  };
+})
