From: "Mica Semrick" <mica@silentumbrella.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cursor-clip: init at 0-unstable-2026-02-10
Date: Wed, 11 Feb 2026 05:57:28 +0000
Message-ID: <489330.patch.c05bdb947066@nixpkgs.nixlore.dev>
In-Reply-To: <489330@nixpkgs.nixlore.dev>
References: <489330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489330/commits/c05bdb9470662e4577e548e61f06816d6088860a
X-GitHub-Login: paperdigits
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cu/cursor-clip/package.nix | 51 +++++++++++++++++++++++++
 1 file changed, 51 insertions(+)
 create mode 100644 pkgs/by-name/cu/cursor-clip/package.nix

diff --git a/pkgs/by-name/cu/cursor-clip/package.nix b/pkgs/by-name/cu/cursor-clip/package.nix
new file mode 100644
index 000000000000..8fa3261a8057
--- /dev/null
+++ b/pkgs/by-name/cu/cursor-clip/package.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  cairo,
+  glib,
+  pango,
+  gdk-pixbuf,
+  graphene,
+  gtk4,
+  gtk4-layer-shell,
+  libadwaita,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "cursor-clip";
+  version = "0-unstable-2026-02-10";
+
+  src = fetchFromGitHub {
+    owner = "sirulex";
+    repo = "cursor-clip";
+    rev = "ad677e4b65340647b95b02a3cd1d955111506695";
+    hash = "sha256-Hxg57v+gFjW7XyoGIGt7Pw4uXokBIWw88/0a00PzckI=";
+  };
+
+  cargoHash = "sha256-5p5tt3dnluRkY0/zIXv6p8mi/hd42yV2E8qsVy+lqz0=";
+
+  nativeBuildInputs = [
+    pkg-config
+    glib
+  ];
+
+  buildInputs = [
+    cairo
+    pango
+    gdk-pixbuf
+    graphene
+    gtk4
+    gtk4-layer-shell
+    libadwaita
+  ];
+
+  meta = {
+    description = "Cursor Clip - GTK4 Clipboard Manager with dynamic positioning. Features a Windows 11–style clipboard history, adapted to native GNOME design";
+    homepage = "https://github.com/sirulex/cursor-clip";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ paperdigits ];
+    mainProgram = "cursor-clip";
+  };
+})
