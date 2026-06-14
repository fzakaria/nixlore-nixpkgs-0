From: "Denis Georgiev" <d1bg@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] frzscr: init at 1.1.0
Date: Sun, 14 Jun 2026 10:42:14 +0000
Message-ID: <531610.patch.c9e5058f8d02@nixpkgs.nixlore.dev>
In-Reply-To: <531610@nixpkgs.nixlore.dev>
References: <531610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531610/commits/c9e5058f8d02cbcbff82ad88b579360861a283b4
X-GitHub-Login: d1BG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/frzscr/package.nix | 59 ++++++++++++++++++++++++++++++
 1 file changed, 59 insertions(+)
 create mode 100644 pkgs/by-name/fr/frzscr/package.nix

diff --git a/pkgs/by-name/fr/frzscr/package.nix b/pkgs/by-name/fr/frzscr/package.nix
new file mode 100644
index 000000000000..247327d28680
--- /dev/null
+++ b/pkgs/by-name/fr/frzscr/package.nix
@@ -0,0 +1,59 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  meson,
+  ninja,
+  pkg-config,
+  scdoc,
+  wayland-scanner,
+  pixman,
+  libpng,
+  libjpeg,
+  wayland,
+  wayland-protocols,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "frzscr";
+  version = "1.1.0";
+
+  src = fetchFromGitHub {
+    owner = "heather7283";
+    repo = "frzscr";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-DwgmAdDi5Ez6SLwBeVUIilbgPZGv7LaODERHaFirjFo=";
+  };
+
+  depsBuildBuild = [
+    pkg-config
+  ];
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+    scdoc
+    wayland-scanner
+  ];
+
+  buildInputs = [
+    pixman
+    libpng
+    libjpeg
+    wayland
+    wayland-protocols
+  ];
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  meta = {
+    homepage = "https://github.com/heather7283/frzscr";
+    description = "Freeze screen (wayland)";
+    license = lib.licenses.gpl3Only;
+    mainProgram = "frzscr";
+    maintainers = with lib.maintainers; [ deni111bg ];
+    platforms = lib.platforms.linux;
+  };
+})
