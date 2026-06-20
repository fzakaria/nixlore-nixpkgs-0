From: "Xavier Araque" <franciscoxa.araquearguello@colaborador.grupoveci.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] shellbar: init at 1.9.0
Date: Sat, 20 Jun 2026 18:08:23 +0000
Message-ID: <533670.patch.f5de0c250d90@nixpkgs.nixlore.dev>
In-Reply-To: <533670@nixpkgs.nixlore.dev>
References: <533670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533670/commits/f5de0c250d90259c23adebcaf31248d2f65c8241
X-GitHub-Login: rendergraf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A Ghostty-like terminal emulator with a configurable command toolbar,
built on libghostty-vt (MIT)
---
 pkgs/by-name/sh/shellbar/package.nix | 64 ++++++++++++++++++++++++++++
 1 file changed, 64 insertions(+)
 create mode 100644 pkgs/by-name/sh/shellbar/package.nix

diff --git a/pkgs/by-name/sh/shellbar/package.nix b/pkgs/by-name/sh/shellbar/package.nix
new file mode 100644
index 000000000000..dae327d381c6
--- /dev/null
+++ b/pkgs/by-name/sh/shellbar/package.nix
@@ -0,0 +1,64 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, cmake
+, ninja
+, pkg-config
+, zig
+, gtk4
+, libadwaita
+, cairo
+, pango
+, gdk-pixbuf
+, graphene
+, harfbuzz
+, vulkan-headers
+, vulkan-loader
+, glib
+, wrapGAppsHook4
+}:
+
+stdenv.mkDerivation rec {
+  pname = "shellbar";
+  version = "1.9.0";
+
+  src = fetchFromGitHub {
+    owner = "rendergraf";
+    repo = "shellbar";
+    rev = "v${version}";
+    hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+    pkg-config
+    zig
+    wrapGAppsHook4
+  ];
+
+  buildInputs = [
+    gtk4
+    libadwaita
+    cairo
+    pango
+    gdk-pixbuf
+    graphene
+    harfbuzz
+    vulkan-headers
+    vulkan-loader
+    glib
+  ];
+
+  cmakeFlags = [
+    "-DCMAKE_BUILD_TYPE=Release"
+  ];
+
+  meta = with lib; {
+    description = "A Ghostty-like terminal emulator with a configurable command toolbar";
+    homepage = "https://github.com/rendergraf/shellbar";
+    license = licenses.mit;
+    platforms = platforms.linux;
+    mainProgram = "shellbar";
+  };
+}
