From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] reflection: init at 0.4
Date: Tue, 18 Aug 2026 09:59:00 +0000
Message-ID: <553858.patch.f0da025ffbd8@nixpkgs.nixlore.dev>
In-Reply-To: <553858@nixpkgs.nixlore.dev>
References: <553858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553858/commits/f0da025ffbd8aa8538413df5747daabfd2d515fa
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Hugo Renard <hugo.renard@proton.me>
Co-authored-by: Fedi Jamoussi <Fedi.Jamoussi@protonmail.ch>
Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 pkgs/by-name/re/reflection/package.nix | 85 ++++++++++++++++++++++++++
 1 file changed, 85 insertions(+)
 create mode 100644 pkgs/by-name/re/reflection/package.nix

diff --git a/pkgs/by-name/re/reflection/package.nix b/pkgs/by-name/re/reflection/package.nix
new file mode 100644
index 000000000000..e282beb2bb07
--- /dev/null
+++ b/pkgs/by-name/re/reflection/package.nix
@@ -0,0 +1,85 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  wrapGAppsHook4,
+
+  rustPlatform,
+  pkg-config,
+  meson,
+  ninja,
+  cargo,
+  rustc,
+
+  cairo,
+  gdk-pixbuf,
+  gtk4,
+  gtksourceview5,
+  libadwaita,
+  pango,
+  sqlite,
+  glib,
+  openssl,
+  libspelling,
+  blueprint-compiler,
+  desktop-file-utils,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "reflection";
+  version = "0.4";
+
+  src = fetchFromGitHub {
+    owner = "p2panda";
+    repo = "reflection";
+    tag = finalAttrs.version;
+    hash = "sha256-VPfYbMAyKv+2lWJ/TcQ7Em6kbutnJQIgbBTEqOnEDcc=";
+  };
+
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit (finalAttrs) pname version src;
+    hash = "sha256-3RR/YfJsq0eaRhaVVnocV5R1fbQ6YKsQ3QVZ1dc5HsI=";
+  };
+
+  env = {
+    LIBSQLITE3_SYS_USE_PKG_CONFIG = true;
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    blueprint-compiler
+    cargo
+    desktop-file-utils
+    glib
+    meson
+    ninja
+    pkg-config
+    rustPlatform.cargoSetupHook
+    rustc
+    wrapGAppsHook4
+  ];
+
+  buildInputs = [
+    cairo
+    gdk-pixbuf
+    glib
+    gtk4
+    gtksourceview5
+    libadwaita
+    libspelling
+    openssl
+    pango
+    sqlite
+  ];
+
+  meta = {
+    description = "Collaborative, local-first GTK text editor";
+    homepage = "https://github.com/p2panda/reflection";
+    license = lib.licenses.gpl3Only;
+    platforms = lib.platforms.linux;
+    mainProgram = "reflection";
+    maintainers = with lib.maintainers; [ hougo ];
+    teams = with lib.teams; [ ngi ];
+  };
+})
