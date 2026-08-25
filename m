From: "Corbin Wunderlich" <corbin@wcopy.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] sw_swaybg: init at 0-unstable-2026-04-04
Date: Tue, 25 Aug 2026 18:42:54 +0000
Message-ID: <556488.patch.5a4e50c92fc7@nixpkgs.nixlore.dev>
In-Reply-To: <556488@nixpkgs.nixlore.dev>
References: <556488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556488/commits/5a4e50c92fc7d38ed1f79617be5fc7a90f4e2650
X-GitHub-Login: corbinwunderlich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sw/sw_swaybg/package.nix | 73 +++++++++++++++++++++++++++
 1 file changed, 73 insertions(+)
 create mode 100644 pkgs/by-name/sw/sw_swaybg/package.nix

diff --git a/pkgs/by-name/sw/sw_swaybg/package.nix b/pkgs/by-name/sw/sw_swaybg/package.nix
new file mode 100644
index 000000000000..961fb83421c4
--- /dev/null
+++ b/pkgs/by-name/sw/sw_swaybg/package.nix
@@ -0,0 +1,73 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  pkg-config,
+  resvg,
+  wayland,
+  wayland-scanner,
+  wayland-protocols,
+  libxkbcommon,
+}:
+stdenv.mkDerivation rec {
+  pname = "sw_swaybg";
+  version = "0-unstable-2026-04-04";
+
+  src = fetchFromGitHub {
+    owner = "pd2s";
+    repo = "sw";
+    rev = "fe226c9de2c5034eb13aa0d76ecf73d81fabdec0";
+    hash = "sha256-uWKJfJXVfUQrdThnBURloTLDQpn138wpIOHXKQg2E7c=";
+  };
+
+  sourceRoot = "${src.name}/examples/sw_swaybg";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    pkg-config
+    wayland-scanner
+  ];
+
+  buildInputs = [
+    resvg
+    wayland
+    libxkbcommon
+  ];
+
+  NIX_CFLAGS_COMPILE = "-I${src} -I./include";
+  NIX_LDFLAGS = "-lwayland-client -lresvg";
+
+  postConfigure = ''
+    mkdir -p include
+
+    wayland-scanner private-code ${wayland-protocols}/share/wayland-protocols/stable/xdg-shell/xdg-shell.xml include/xdg-shell.c
+    wayland-scanner private-code $src/wlr-layer-shell-unstable-v1.xml include/wlr-layer-shell-unstable-v1.c
+    wayland-scanner private-code ${wayland-protocols}/share/wayland-protocols/unstable/tablet/tablet-unstable-v2.xml include/tablet-unstable-v2.c
+    wayland-scanner private-code ${wayland-protocols}/share/wayland-protocols/staging/cursor-shape/cursor-shape-v1.xml include/cursor-shape-v1.c
+    wayland-scanner private-code ${wayland-protocols}/share/wayland-protocols/unstable/xdg-decoration/xdg-decoration-unstable-v1.xml include/xdg-decoration-unstable-v1.c
+    wayland-scanner client-header ${wayland-protocols}/share/wayland-protocols/stable/xdg-shell/xdg-shell.xml include/xdg-shell.h
+    wayland-scanner client-header $src/wlr-layer-shell-unstable-v1.xml include/wlr-layer-shell-unstable-v1.h
+    wayland-scanner client-header ${wayland-protocols}/share/wayland-protocols/staging/cursor-shape/cursor-shape-v1.xml include/cursor-shape-v1.h
+    wayland-scanner client-header ${wayland-protocols}/share/wayland-protocols/unstable/xdg-decoration/xdg-decoration-unstable-v1.xml include/xdg-decoration-unstable-v1.h
+  '';
+
+  buildPhase = ''
+    ./build.sh
+  '';
+
+  installPhase = ''
+    mkdir -p $out/bin
+
+    cp -ar sw_swaybg $out/bin
+  '';
+
+  meta = {
+    description = "A feature-compatible swaybg replacement with support for more image formats";
+    homepage = "https://github.com/pd2s/sw";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.corbinwunderlich ];
+    mainProgram = "sw_swaybg";
+  };
+}
