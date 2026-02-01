From: "Reylak" <ANGULO18112008@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] teg: init at 0.13.0
Date: Sun, 01 Feb 2026 18:30:22 +0000
Message-ID: <485987.patch.65f1f46050b4@nixpkgs.nixlore.dev>
In-Reply-To: <485987@nixpkgs.nixlore.dev>
References: <485987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485987/commits/65f1f46050b48c1ab64af6b70a3002adf479bfe8
X-GitHub-Login: Reylak-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/teg/package.nix | 67 +++++++++++++++++++++++++++++++++
 1 file changed, 67 insertions(+)
 create mode 100644 pkgs/by-name/te/teg/package.nix

diff --git a/pkgs/by-name/te/teg/package.nix b/pkgs/by-name/te/teg/package.nix
new file mode 100644
index 000000000000..fa913caf8045
--- /dev/null
+++ b/pkgs/by-name/te/teg/package.nix
@@ -0,0 +1,67 @@
+{
+  stdenv,
+  fetchFromGitHub,
+  autoreconfHook,
+  gettext,
+  glib,
+  gnumake,
+  goocanvas_2,
+  libtool,
+  libxml2,
+  pkg-config,
+  wrapGAppsHook3,
+  xmlto,
+  lib,
+}:
+
+stdenv.mkDerivation(finalAttrs: {
+  pname = "teg";
+  version = "0.13.0";
+
+  src = fetchFromGitHub {
+    owner = "wfx";
+    repo = "teg";
+    tag = finalAttrs.version;
+    hash = "sha256-NbuQOaMFFVFOTvEOHoXuzKccnmyIEKeYdB2bXzpf7VQ=";
+  };
+
+  nativeBuildInputs = [
+    autoreconfHook
+    gettext
+    glib
+    gnumake
+    goocanvas_2
+    libtool
+    libxml2
+    pkg-config
+    wrapGAppsHook3
+    xmlto
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin $out/share/applications $out/share/teg/themes $out/share/glib-2.0/schemas compiled-schema
+
+    cp teg* $out/bin
+
+    cp client/gui-gnome/teg.desktop $out/share/applications
+
+    cp -r client/themes/* $out/share/teg/themes
+    ls client/themes
+
+    glib-compile-schemas --targetdir=compiled-schema client/gui-gnome
+    cp compiled-schema/gschemas.compiled $out/share/glib-2.0/schemas
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Clone of the board game Plan Tactico y Estrategico de la Guerra";
+    longDescription = "Tenes Empanadas Graciela (TEG) is a clone of 'Plan Tactico y Estrategico de la Guerra', which is a pseudo-clone of Risk, a multiplayer turn-based strategy game.";
+    license = lib.licenses.gpl2Only;
+    mainProgram = "tegclient";
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ reylak ];
+  };
+})
