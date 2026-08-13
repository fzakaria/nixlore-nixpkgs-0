From: "ceridwen15" <ceridwen@tutamail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] xroar: init at 1.13.0.dev-unstable-2026-08-07
Date: Thu, 13 Aug 2026 14:35:34 +0000
Message-ID: <552319.patch.f59f0a140820@nixpkgs.nixlore.dev>
In-Reply-To: <552319@nixpkgs.nixlore.dev>
References: <552319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552319/commits/f59f0a1408204010432f95b7dd505a7625b81d18
X-GitHub-Login: NonsensicalNickname
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xr/xroar/package.nix | 65 +++++++++++++++++++++++++++++++
 1 file changed, 65 insertions(+)
 create mode 100644 pkgs/by-name/xr/xroar/package.nix

diff --git a/pkgs/by-name/xr/xroar/package.nix b/pkgs/by-name/xr/xroar/package.nix
new file mode 100644
index 000000000000..80d0cc0f2d40
--- /dev/null
+++ b/pkgs/by-name/xr/xroar/package.nix
@@ -0,0 +1,65 @@
+{
+  lib,
+  stdenv,
+  fetchgit,
+  testers,
+  wrapGAppsHook3,
+  gobject-introspection,
+  texinfo,
+  pkg-config,
+  autoreconfHook,
+  pulseaudio,
+  libpng,
+  gtk3,
+  gdk-pixbuf,
+  gsettings-desktop-schemas,
+  adwaita-icon-theme,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xroar";
+  version = "1.13.0.dev-unstable-2026-08-07";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchgit {
+    url = "https://www.6809.org.uk/git/xroar.git";
+    rev = "190788e71ae63a4ca44f4e6e66f907852aaf26bb";
+    hash = "sha256-GMOh7EQT7u4JeRnIHaSIZqgTTWK4s/3jXtNscGuOm5w=";
+  };
+
+  nativeBuildInputs = [
+    wrapGAppsHook3
+    gobject-introspection
+
+    texinfo
+    pkg-config
+    autoreconfHook
+  ];
+
+  buildInputs = [
+    pulseaudio
+    libpng
+    gtk3
+    gdk-pixbuf
+    gsettings-desktop-schemas
+    adwaita-icon-theme
+  ];
+
+  passthru.tests.version = testers.testVersion {
+    package = finalAttrs.finalPackage;
+    command = "xroar --version";
+    version = "XRoar ${builtins.elemAt (lib.splitString "-" finalAttrs.version) 0}";
+  };
+
+  meta = {
+    description = "Emulator for the Dragon 32/64; Tandy Colour Computers 1, 2 and 3; the Tandy MC-10; and others";
+    homepage = "https://www.6809.org.uk/xroar/";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [
+      ceridwen15
+    ];
+    platforms = lib.platforms.linux;
+    mainProgram = "xroar";
+  };
+})
