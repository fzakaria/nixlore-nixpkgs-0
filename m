From: "Denis Georgiev" <d1bg@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] frzscr: init at 1.1.0
Date: Sun, 14 Jun 2026 10:15:58 +0000
Message-ID: <531607.patch.358427951e20@nixpkgs.nixlore.dev>
In-Reply-To: <531607@nixpkgs.nixlore.dev>
References: <531607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531607/commits/358427951e209585b0737efae7d9ae325def6192
X-GitHub-Login: d1BG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/frzscr/package.nix | 58 ++++++++++++++++++++++++++++++
 1 file changed, 58 insertions(+)
 create mode 100644 pkgs/by-name/fr/frzscr/package.nix

diff --git a/pkgs/by-name/fr/frzscr/package.nix b/pkgs/by-name/fr/frzscr/package.nix
new file mode 100644
index 000000000000..616176b60ab5
--- /dev/null
+++ b/pkgs/by-name/fr/frzscr/package.nix
@@ -0,0 +1,58 @@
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
+    rev = "v${finalAttrs.version}";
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
