From: "itsyunaya" <40719746+itsyunaya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gaypanel: init at 1.0.0
Date: Wed, 22 Jul 2026 12:38:09 +0000
Message-ID: <544536.patch.784cb61ce611@nixpkgs.nixlore.dev>
In-Reply-To: <544536@nixpkgs.nixlore.dev>
References: <544536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544536/commits/784cb61ce61162cfd2c09a79340703992da44d4b
X-GitHub-Login: itsyunaya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ga/gaypanel/package.nix | 56 ++++++++++++++++++++++++++++
 1 file changed, 56 insertions(+)
 create mode 100644 pkgs/by-name/ga/gaypanel/package.nix

diff --git a/pkgs/by-name/ga/gaypanel/package.nix b/pkgs/by-name/ga/gaypanel/package.nix
new file mode 100644
index 000000000000..2c58faa484ab
--- /dev/null
+++ b/pkgs/by-name/ga/gaypanel/package.nix
@@ -0,0 +1,56 @@
+{
+  alsa-lib,
+  blueprint-compiler,
+  dbus,
+  fetchFromCodeberg,
+  gdk-pixbuf,
+  glib,
+  gtk4,
+  gtk4-layer-shell,
+  lib,
+  libadwaita,
+  libxkbcommon,
+  pango,
+  pkg-config,
+  rustPlatform,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "gaypanel";
+  version = "1.0.0";
+
+  src = fetchFromCodeberg {
+    owner = "pastthepixels";
+    repo = "gaypanel";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Hli57fE4lAfhUQf4kjRqvu+QwMy2U81hMzKjSUB3aoI=";
+  };
+
+  cargoHash = "sha256-1kNqtuley4L7VAq2UgJk/BWVqKNtvrQ3sNx+J1ZTIdI=";
+
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    blueprint-compiler
+    pkg-config
+  ];
+
+  buildInputs = [
+    alsa-lib
+    dbus
+    gdk-pixbuf
+    glib
+    gtk4
+    gtk4-layer-shell
+    libadwaita
+    libxkbcommon
+    pango
+  ];
+
+  meta = {
+    description = "Panel for Wayland compositors";
+    homepage = "https://codeberg.org/pastthepixels/gaypanel";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ itsyunaya ];
+    mainProgram = "gaypanel";
+  };
+})
