From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] pantheon.elementary-monitor: 0.17.2 -> 8.0.0
Date: Fri, 10 Oct 2025 14:27:06 +0000
Message-ID: <450691.patch.124ed3c01cb0@nixpkgs.nixlore.dev>
In-Reply-To: <450691@nixpkgs.nixlore.dev>
References: <450691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450691/commits/124ed3c01cb0c196418d6378302c3a05efaf0644
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/elementary/monitor/compare/0.17.2...8.0.0
---
 pkgs/applications/system/monitor/default.nix  | 116 ------------------
 .../apps/elementary-monitor/default.nix       |  93 ++++++++++++++
 pkgs/desktops/pantheon/default.nix            |   2 +
 pkgs/top-level/aliases.nix                    |   1 +
 pkgs/top-level/all-packages.nix               |   4 -
 5 files changed, 96 insertions(+), 120 deletions(-)
 delete mode 100644 pkgs/applications/system/monitor/default.nix
 create mode 100644 pkgs/desktops/pantheon/apps/elementary-monitor/default.nix

diff --git a/pkgs/applications/system/monitor/default.nix b/pkgs/applications/system/monitor/default.nix
deleted file mode 100644
index 5115a6e12d72..000000000000
--- a/pkgs/applications/system/monitor/default.nix
+++ /dev/null
@@ -1,116 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  gitUpdater,
-  meson,
-  ninja,
-  vala,
-  pkg-config,
-  pantheon,
-  python3,
-  curl,
-  flatpak,
-  gettext,
-  glib,
-  gtk3,
-  json-glib,
-  libwnck,
-  libgee,
-  libgtop,
-  libhandy,
-  sassc,
-  udisks2,
-  wrapGAppsHook3,
-  libX11,
-  libXext,
-  libXNVCtrl,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "monitor";
-  version = "0.17.2";
-
-  src = fetchFromGitHub {
-    owner = "stsdc";
-    repo = "monitor";
-    rev = version;
-    hash = "sha256-Kk3L4hfHon0B6Y6vU7en1UFpg221+EiVCxMX9mvu7pU=";
-    fetchSubmodules = true;
-  };
-
-  nativeBuildInputs = [
-    gettext
-    meson
-    ninja
-    vala
-    pkg-config
-    python3
-    wrapGAppsHook3
-  ];
-
-  buildInputs = [
-    curl
-    flatpak
-    glib
-    gtk3
-    json-glib
-    pantheon.granite
-    pantheon.wingpanel
-    libgee
-    libgtop
-    libhandy
-    libwnck
-    sassc
-    udisks2
-    libX11
-    libXext
-    libXNVCtrl
-  ];
-
-  # Force link against Xext, otherwise build fails with:
-  # ld: /nix/store/...-libXNVCtrl-495.46/lib/libXNVCtrl.a(NVCtrl.o): undefined reference to symbol 'XextAddDisplay'
-  # ld: /nix/store/...-libXext-1.3.4/lib/libXext.so.6: error adding symbols: DSO missing from command line
-  # https://github.com/stsdc/monitor/issues/292
-  NIX_LDFLAGS = "-lXext";
-
-  mesonFlags = [ "-Dindicator-wingpanel=enabled" ];
-
-  postPatch = ''
-    chmod +x meson/post_install.py
-    patchShebangs meson/post_install.py
-
-    # Alternatively, using pkg-config here should just work.
-    substituteInPlace meson.build --replace \
-      "meson.get_compiler('c').find_library('libcurl', dirs: vapidir)" \
-      "meson.get_compiler('c').find_library('libcurl', dirs: '${curl.out}/lib')"
-
-    # Fix build with Vala 0.56.18
-    # https://github.com/elementary/monitor/issues/444
-    for i in $(find src/Resources -type f -name "*.vala"); do
-      substituteInPlace $i --replace-warn "[Compact]" ""
-    done
-  '';
-
-  passthru = {
-    updateScript = gitUpdater {
-      # Upstream frequently tags these to fix CI, which are mostly irrelevant to us.
-      ignoredVersions = "-";
-    };
-  };
-
-  meta = with lib; {
-    description = "Manage processes and monitor system resources";
-    longDescription = ''
-      Manage processes and monitor system resources.
-      To use the wingpanel indicator in this application, see the Pantheon
-      section in the NixOS manual.
-    '';
-    homepage = "https://github.com/stsdc/monitor";
-    maintainers = with maintainers; [ xiorcale ];
-    teams = [ teams.pantheon ];
-    platforms = platforms.linux;
-    license = licenses.gpl3Plus;
-    mainProgram = "com.github.stsdc.monitor";
-  };
-}
diff --git a/pkgs/desktops/pantheon/apps/elementary-monitor/default.nix b/pkgs/desktops/pantheon/apps/elementary-monitor/default.nix
new file mode 100644
index 000000000000..0bcd1ea66166
--- /dev/null
+++ b/pkgs/desktops/pantheon/apps/elementary-monitor/default.nix
@@ -0,0 +1,93 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  desktop-file-utils,
+  gettext,
+  meson,
+  ninja,
+  pkg-config,
+  sassc,
+  vala,
+  wrapGAppsHook4,
+  flatpak,
+  glib,
+  granite7,
+  gtk4,
+  json-glib,
+  libadwaita,
+  libgee,
+  libgtop,
+  libX11,
+  linuxPackages,
+  live-chart,
+  pciutils,
+  udisks2,
+  wingpanel,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "elementary-monitor";
+  version = "8.0.0";
+
+  src = fetchFromGitHub {
+    owner = "elementary";
+    repo = "monitor";
+    tag = finalAttrs.version;
+    hash = "sha256-pFyDC22YzThHPElBt/JjFP1A8hoCw9QoIjS2Re8Se9w=";
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    desktop-file-utils
+    gettext
+    meson
+    ninja
+    pkg-config
+    sassc
+    vala
+    wrapGAppsHook4
+  ];
+
+  buildInputs = [
+    flatpak
+    glib
+    granite7
+    gtk4
+    json-glib
+    libadwaita
+    libgee
+    libgtop
+    libX11
+    linuxPackages.nvidia_x11.settings.libXNVCtrl
+    live-chart
+    pciutils
+    udisks2
+    wingpanel
+  ];
+
+  mesonFlags = [ "-Dindicator-wingpanel=enabled" ];
+
+  postPatch = ''
+    # Fix build with Vala 0.56.18
+    # https://github.com/elementary/monitor/issues/444
+    for i in $(find src/Resources -type f -name "*.vala"); do
+      substituteInPlace $i --replace-warn "[Compact]" ""
+    done
+  '';
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Manage processes and monitor system resources";
+    homepage = "https://github.com/elementary/monitor";
+    teams = [ lib.teams.pantheon ];
+    platforms = lib.platforms.linux;
+    license = lib.licenses.gpl3Plus;
+    mainProgram = "io.elementary.monitor";
+  };
+})
diff --git a/pkgs/desktops/pantheon/default.nix b/pkgs/desktops/pantheon/default.nix
index 8fec1aa39ad7..2a37d4bf0d31 100644
--- a/pkgs/desktops/pantheon/default.nix
+++ b/pkgs/desktops/pantheon/default.nix
@@ -76,6 +76,8 @@ lib.makeScope pkgs.newScope (
 
     elementary-maps = callPackage ./apps/elementary-maps { };
 
+    elementary-monitor = callPackage ./apps/elementary-monitor { };
+
     elementary-music = callPackage ./apps/elementary-music { };
 
     elementary-photos = callPackage ./apps/elementary-photos { };
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 4076bacec858..88a97c9b8ee4 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1734,6 +1734,7 @@ mapAliases {
   mod_spkac = throw "'mod_spkac' has been renamed to/replaced by 'apacheHttpdPackages.mod_spkac'"; # Converted to throw 2024-10-17
   mod_pkcs12 = throw "'mod_pkcs12' has been renamed to/replaced by 'apacheHttpdPackages.mod_pkcs12'"; # Converted to throw 2024-10-17
   mod_timestamp = throw "'mod_timestamp' has been renamed to/replaced by 'apacheHttpdPackages.mod_timestamp'"; # Converted to throw 2024-10-17
+  monitor = pantheon.elementary-monitor; # Added 2025-10-10
   mono-addins = throw "mono-addins has been removed due to its dependency on the removed mono4. Consider alternative frameworks or migrate to newer .NET technologies."; # Added 2025-08-25
   mono4 = mono6; # Added 2025-08-25
   mono5 = mono6; # Added 2025-08-25
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7095a4494e79..3e644065dac6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11922,10 +11922,6 @@ with pkgs;
     ocamlPackages = ocaml-ng.ocamlPackages_4_14_unsafe_string;
   };
 
-  monitor = callPackage ../applications/system/monitor {
-    libXNVCtrl = linuxPackages.nvidia_x11.settings.libXNVCtrl;
-  };
-
   moolticute = libsForQt5.callPackage ../applications/misc/moolticute { };
 
   mopidyPackages =
