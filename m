From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gamepad-mirror: init at 0.3-unstable-2025-10-18
Date: Wed, 29 Apr 2026 19:44:20 +0000
Message-ID: <514829.patch.2d52408364d5@nixpkgs.nixlore.dev>
In-Reply-To: <514829@nixpkgs.nixlore.dev>
References: <514829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514829/commits/2d52408364d51e960a993a6d8015c040eb4e2b79
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

found this on https://arewelibadwaitayet.com/, looked neat

https://codeberg.org/vendillah/GamepadMirror
https://flathub.org/en/apps/page.codeberg.vendillah.GamepadMirror

man was this hard to debug and make hermetic
---
 pkgs/by-name/ga/gamepad-mirror/package.nix | 105 +++++++++++++++++++++
 1 file changed, 105 insertions(+)
 create mode 100644 pkgs/by-name/ga/gamepad-mirror/package.nix

diff --git a/pkgs/by-name/ga/gamepad-mirror/package.nix b/pkgs/by-name/ga/gamepad-mirror/package.nix
new file mode 100644
index 000000000000..a21f41375c82
--- /dev/null
+++ b/pkgs/by-name/ga/gamepad-mirror/package.nix
@@ -0,0 +1,105 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitea,
+  appstream,
+  cmake,
+  desktop-file-utils,
+  gettext,
+  gjs,
+  glib,
+  gtk4,
+  graphene,
+  gobject-introspection,
+  pango,
+  harfbuzz,
+  gdk-pixbuf,
+  libadwaita,
+  libmanette,
+  libgudev,
+  meson,
+  ninja,
+  pkg-config,
+  wrapGAppsHook4,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "gamepad-mirror";
+  version = "0.3-unstable-2025-10-18";
+
+  src = fetchFromGitea {
+    domain = "codeberg.org";
+    owner = "vendillah";
+    repo = "GamepadMirror";
+    rev = "aa86d55f21b4d206eab61d0bf7cd9ccafc8aa607";
+    hash = "sha256-ZpBsJRQWRoAwp2G6CzVMtb+j71F0BbJuQ8vUnoZfEgc=";
+  };
+
+  __structuredAttrs = true;
+
+  strictDeps = true;
+  nativeBuildInputs = [
+    meson
+    wrapGAppsHook4
+    pkg-config
+    cmake
+    ninja
+    gettext # msgfmt
+    appstream
+    gjs
+    desktop-file-utils # desktop-file-validate
+  ];
+
+  buildInputs = [
+    gjs
+    glib
+    gtk4
+  ];
+
+  passthru.giTypelibInputs = [
+    glib
+    gtk4
+    graphene
+    gobject-introspection
+    pango
+    harfbuzz
+    gdk-pixbuf
+    libadwaita
+    libmanette
+    libgudev
+  ];
+
+  preFixup = ''
+    gappsWrapperArgs+=(
+      --prefix GI_TYPELIB_PATH : ${
+        lib.makeSearchPathOutput "out" "lib/girepository-1.0" finalAttrs.passthru.giTypelibInputs
+      }
+    )
+  '';
+
+  # tries to look for .foobar-wrapped.{data,src}.gresource, switch to the hardcoded one
+  # TODO: why doesn't --inherit-argv0 work?
+  postFixup = ''
+    mv -v $out/share/gamepad-mirror/{page.codeberg.vendillah.GamepadMirror,gamepad-mirror}.data.gresource
+    mv -v $out/share/gamepad-mirror/{page.codeberg.vendillah.GamepadMirror,gamepad-mirror}.src.gresource
+  '';
+
+  doInstallCheck = true;
+  installCheckPhase = ''
+    runHook preInstallCheck
+    (
+      set -x
+      env -i $out/bin/${finalAttrs.meta.mainProgram} --help
+    )
+    runHook postInstallCheck
+  '';
+
+  meta = {
+    description = "Small Adwaita application to show game pad inputs using libmanette";
+    homepage = "https://codeberg.org/vendillah/GamepadMirror";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ pbsds ];
+    mainProgram = "page.codeberg.vendillah.GamepadMirror";
+    platforms = lib.platforms.linux;
+  };
+})
