From: "Leonard-Orlando Jonathan Menzel" <leonard-orlando.jonathan.menzel@stud.th-luebeck.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mensa-sh: init at 0.1.4
Date: Wed, 18 Feb 2026 10:49:12 +0000
Message-ID: <491730.patch.0cf131ee4e3b@nixpkgs.nixlore.dev>
In-Reply-To: <491730@nixpkgs.nixlore.dev>
References: <491730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491730/commits/0cf131ee4e3b720a5f0084901b223a9a2278280e
X-GitHub-Login: lomenzel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/mensa-sh/package.nix | 67 ++++++++++++++++++++++++++++
 1 file changed, 67 insertions(+)
 create mode 100644 pkgs/by-name/me/mensa-sh/package.nix

diff --git a/pkgs/by-name/me/mensa-sh/package.nix b/pkgs/by-name/me/mensa-sh/package.nix
new file mode 100644
index 000000000000..15fb56f57a4c
--- /dev/null
+++ b/pkgs/by-name/me/mensa-sh/package.nix
@@ -0,0 +1,67 @@
+{
+  stdenv,
+  lib,
+  meson,
+  glib,
+  gtk4,
+  libsoup_3,
+  gjs,
+  desktop-file-utils,
+  ninja,
+  gobject-introspection,
+  libadwaita,
+  wrapGAppsHook4,
+  glib-networking,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "mensa-sh";
+  version = "0.1.4";
+  strictDeps = true;
+  nativeBuildInputs = [
+    meson
+    glib
+    desktop-file-utils
+    ninja
+    gobject-introspection
+    wrapGAppsHook4
+  ];
+  buildInputs = [
+    gtk4
+    libadwaita
+    libsoup_3
+    glib-networking
+  ];
+
+  postPatch = ''
+    substituteInPlace ./src/meson.build \
+      --replace-fail "bin_conf.set('GJS', find_program('gjs').full_path())" \
+      "bin_conf.set('GJS', '${lib.getExe gjs}')"
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  postInstall = ''
+    ln -s $out/share/mensa-sh/digital.fischers.mensash.src.gresource \
+          $out/share/mensa-sh/mensa-sh.src.gresource
+    ln -s $out/share/mensa-sh/digital.fischers.mensash.data.gresource \
+          $out/share/mensa-sh/mensa-sh.data.gresource
+    ln -s $out/bin/digital.fischers.mensash \
+          $out/bin/mensa-sh
+  '';
+  src = fetchFromGitHub {
+    owner = "importantus";
+    repo = "mensa-sh-gnome";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-8LZWm0zxltuDqdu6TPHB+QoZbvXQNFqMT7C8lkdCDdQ=";
+  };
+
+  meta = {
+    homepage = "https://github.com/importantus/mensa-sh-gnome";
+    description = "GTK4/Libadwaita client for the menus of the canteens and cafeterias in Schleswig-Holstein";
+    license = lib.licenses.gpl3Plus;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ lomenzel ];
+  };
+})
