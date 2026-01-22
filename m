From: "drafolin" <derg@drafolin.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tonearm: init at 1.2.0
Date: Thu, 22 Jan 2026 22:26:28 +0000
Message-ID: <482825.patch.f7d667dde28a@nixpkgs.nixlore.dev>
In-Reply-To: <482825@nixpkgs.nixlore.dev>
References: <482825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482825/commits/f7d667dde28a47b505897e6d8534c2bd32377939
X-GitHub-Login: drafolin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/to/tonearm/package.nix | 120 ++++++++++++++++++++++++++++
 1 file changed, 120 insertions(+)
 create mode 100644 pkgs/by-name/to/tonearm/package.nix

diff --git a/pkgs/by-name/to/tonearm/package.nix b/pkgs/by-name/to/tonearm/package.nix
new file mode 100644
index 000000000000..ec876a36ca82
--- /dev/null
+++ b/pkgs/by-name/to/tonearm/package.nix
@@ -0,0 +1,120 @@
+{
+  buildGoModule,
+  cairo,
+  copyDesktopItems,
+  fetchFromGitea,
+  gdk-pixbuf,
+  glib,
+  glib-networking,
+  gobject-introspection,
+  graphene,
+  gst_all_1,
+  gtk4,
+  lib,
+  libadwaita,
+  libsecret,
+  librsvg,
+  makeDesktopItem,
+  makeWrapper,
+  pango,
+  pkg-config,
+  symlinkJoin,
+  wrapGAppsHook4,
+}:
+let
+  libraryPath = symlinkJoin {
+    name = "tonearm-puregotk-lib-folder";
+    paths = [
+      cairo
+      gdk-pixbuf
+      glib.out
+      graphene
+      pango.out
+      gtk4
+      libadwaita
+      libsecret
+      gobject-introspection
+      librsvg
+    ];
+  };
+in
+buildGoModule (finalAttrs: {
+  pname = "tonearm";
+  version = "1.2.0";
+  src = fetchFromGitea {
+    domain = "codeberg.org";
+    owner = "dergs";
+    repo = "Tonearm";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-2on27z3BRf63gjs3NKmF9H0Le7hBdaHRUp8WQgFs3QU=";
+  };
+  vendorHash = "sha256-j+7cobxVGNuZFYeRn5ad7XT4um8WNWE1byFo7qo9zK0=";
+
+  ldflags = [
+    "-X \"codeberg.org/dergs/tonearm/internal/ui.Version=${finalAttrs.version}\""
+  ];
+
+  buildInputs = [
+    glib-networking
+    gst_all_1.gstreamer
+    gst_all_1.gst-plugins-base
+    gst_all_1.gst-plugins-good
+    gst_all_1.gst-plugins-bad
+    gtk4
+    libsecret
+  ];
+  doCheck = false;
+  nativeBuildInputs = [
+    pkg-config
+    copyDesktopItems
+    makeWrapper
+    wrapGAppsHook4
+  ];
+
+  subPackages = [
+    "cmd/tonearm"
+  ];
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "dev.dergs.Tonearm";
+      exec = "tonearm %u";
+      icon = "dev.dergs.Tonearm";
+      comment = "Tonearm is a GTK client for TIDAL written in GoLang.";
+      desktopName = "Tonearm";
+      mimeTypes = [
+        "x-scheme-handler/tidal"
+      ];
+      categories = [
+        "Audio"
+        "AudioVideo"
+        "Music"
+        "GNOME"
+        "GTK"
+      ];
+    })
+  ];
+
+  postInstall = ''
+    wrapProgram $out/bin/tonearm \
+      --prefix GST_PLUGIN_PATH : "$GST_PLUGIN_SYSTEM_PATH_1_0" \
+      --set-default PUREGOTK_LIB_FOLDER ${libraryPath}/lib \
+      ''${gappsWrapperArgs[@]}
+    install -Dm444 internal/icons/hicolor/scalable/apps/dev.dergs.Tonearm.svg -t $out/share/icons/hicolor/scalable/apps
+    install -Dm444 internal/icons/hicolor/128x128/apps/dev.dergs.Tonearm.png -t $out/share/icons/hicolor/128x128/apps
+    install -Dm444 internal/icons/hicolor/symbolic/apps/dev.dergs.Tonearm-symbolic.svg -t $out/share/icons/hicolor/symbolic/apps
+    install -Dm444 internal/settings/dev.dergs.Tonearm.gschema.xml -t $out/share/glib-2.0/schemas
+    glib-compile-schemas $out/share/glib-2.0/schemas
+  '';
+
+  meta = {
+    description = "Tonearm is a GTK client for TIDAL written in Golang.";
+    homepage = "https://codeberg.org/dergs/Tonearm";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [
+      drafolin
+      nilathedragon
+    ];
+    mainProgram = "tonearm";
+  };
+})
