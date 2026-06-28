From: "samjoshuadud" <calebjoshuaarmojallas@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] waylandar: init at 1.5.0
Date: Sun, 28 Jun 2026 17:37:40 +0000
Message-ID: <536376.patch.68ad5d240031@nixpkgs.nixlore.dev>
In-Reply-To: <536376@nixpkgs.nixlore.dev>
References: <536376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536376/commits/68ad5d240031f3fb5184291ea8f07c0f9e6b698e
X-GitHub-Login: samjoshuadud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix       |   5 ++
 pkgs/by-name/wa/waylandar/package.nix | 119 ++++++++++++++++++++++++++
 2 files changed, 124 insertions(+)
 create mode 100644 pkgs/by-name/wa/waylandar/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 82b9098411a3..b92c500f156e 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -25017,6 +25017,11 @@
     githubId = 32001364;
     name = "Sam";
   };
+  samjoshuadud = {
+    name = "samcjdud";
+    github = "samjoshuadud";
+    githubId = 69428636;
+  };
   samlich = {
     email = "nixos@samli.ch";
     github = "samlich";
diff --git a/pkgs/by-name/wa/waylandar/package.nix b/pkgs/by-name/wa/waylandar/package.nix
new file mode 100644
index 000000000000..14dc1f0a7cdb
--- /dev/null
+++ b/pkgs/by-name/wa/waylandar/package.nix
@@ -0,0 +1,119 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  python3,
+  quickshell,
+  writeShellScriptBin,
+}:
+
+let
+  pythonEnv = python3.withPackages (ps: [
+    ps.google-api-python-client
+    ps.google-auth-httplib2
+    ps.google-auth-oauthlib
+    ps.caldav
+    ps.icalendar
+    ps.recurring-ical-events
+  ]);
+
+  initTheme = writeShellScriptBin "waylandar-init-theme" ''
+    share="$(dirname "$(dirname "$(readlink -f "''${BASH_SOURCE[0]}")")")/share/waylandar"
+
+    if [ -f ~/.config/waylandar/frontend/Theme.qml ]; then
+      cp ~/.config/waylandar/frontend/Theme.qml ~/.config/waylandar/Theme.qml.bak
+    fi
+    rm -rf ~/.config/waylandar/frontend
+    mkdir -p ~/.config/waylandar/frontend/components
+
+    ln -sfn "$share"/frontend/*.qml ~/.config/waylandar/frontend/ 2>/dev/null || true
+    ln -sfn "$share"/frontend/components/*.qml ~/.config/waylandar/frontend/components/ 2>/dev/null || true
+
+    if [ -f ~/.config/waylandar/Theme.qml.bak ]; then
+      mv ~/.config/waylandar/Theme.qml.bak ~/.config/waylandar/frontend/Theme.qml
+    fi
+
+    if [ ! -f ~/.config/waylandar/theme_template.qml ]; then
+      cp "$share"/theme_template.qml ~/.config/waylandar/theme_template.qml
+      chmod 644 ~/.config/waylandar/theme_template.qml
+    fi
+
+    if [ ! -f ~/.config/waylandar/frontend/Theme.qml ]; then
+      cp "$share"/fallback_Theme.qml ~/.config/waylandar/frontend/Theme.qml
+      chmod 644 ~/.config/waylandar/frontend/Theme.qml
+    fi
+  '';
+
+  waylandarCli = writeShellScriptBin "waylandar" ''
+    share="$(dirname "$(dirname "$(readlink -f "''${BASH_SOURCE[0]}")")")/share/waylandar"
+    exec ${pythonEnv}/bin/python "$share/backend/sync.py" "$@"
+  '';
+
+  waylandarWidget = writeShellScriptBin "waylandar-widget" ''
+    binDir="$(dirname "$(readlink -f "''${BASH_SOURCE[0]}")")"
+    source "$binDir/waylandar-init-theme"
+    exec ${quickshell}/bin/quickshell -p ~/.config/waylandar/frontend/widget.qml
+  '';
+
+  waylandarDashboard = writeShellScriptBin "waylandar-dashboard" ''
+    binDir="$(dirname "$(readlink -f "''${BASH_SOURCE[0]}")")"
+    source "$binDir/waylandar-init-theme"
+    exec ${quickshell}/bin/quickshell -p ~/.config/waylandar/frontend/dashboard.qml
+  '';
+in
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "waylandar";
+  version = "1.5.0";
+
+  src = fetchFromGitHub {
+    owner = "samjoshuadud";
+    repo = "waylandar";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-NEP4NhMCeXAc2isHeFTfH/byXV0o2kHg37xZUhFsBNU=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  dontConfigure = true;
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin $out/share/waylandar
+
+    cp -r frontend backend theme_template.qml $out/share/waylandar/
+
+    # Move Theme.qml out of frontend so it is not symlinked as read-only
+    mv $out/share/waylandar/frontend/Theme.qml $out/share/waylandar/fallback_Theme.qml
+
+    # Remove qmldir from installed frontend
+    rm -f $out/share/waylandar/frontend/qmldir
+
+    # Install scripts
+    cp ${initTheme}/bin/waylandar-init-theme $out/bin/waylandar-init-theme
+    cp ${waylandarCli}/bin/waylandar $out/bin/waylandar
+    cp ${waylandarWidget}/bin/waylandar-widget $out/bin/waylandar-widget
+    cp ${waylandarDashboard}/bin/waylandar-dashboard $out/bin/waylandar-dashboard
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Standalone Wayland calendar widget and dashboard built with Quickshell and Python";
+    longDescription = ''
+      Waylandar is a standalone Wayland calendar widget and dashboard that
+      supports Google Calendar, Nextcloud (CalDAV), Apple iCloud, ICS feed
+      subscriptions, and local .ics directories. It features background sync
+      with desktop notifications and optional Matugen theming integration.
+    '';
+    homepage = "https://github.com/samjoshuadud/waylandar";
+    changelog = "https://github.com/samjoshuadud/waylandar/blob/v${finalAttrs.version}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ samjoshuadud ];
+    platforms = lib.platforms.linux;
+    mainProgram = "waylandar-widget";
+  };
+})
