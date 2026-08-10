From: "plrigaux" <491172+plrigaux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] maintainers: add plrigaux
Date: Mon, 10 Aug 2026 00:03:06 +0000
Message-ID: <550950.patch.fe3648360286@nixpkgs.nixlore.dev>
In-Reply-To: <550950@nixpkgs.nixlore.dev>
References: <550950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550950/commits/fe364836028659fabcf84a5a7f5a4f8bf1315967
X-GitHub-Login: plrigaux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sysd-manager: init at 2.20.10

Update pkgs/by-name/sy/sysd-manager/package.nix

Co-authored-by: Nico Felbinger <26925347+felbinger@users.noreply.github.com>

Update pkgs/by-name/sy/sysd-manager/package.nix

Co-authored-by: Nico Felbinger <26925347+felbinger@users.noreply.github.com>

Update pkgs/by-name/sy/sysd-manager/package.nix

Co-authored-by: Nico Felbinger <26925347+felbinger@users.noreply.github.com>

Update pkgs/by-name/sy/sysd-manager/package.nix

Co-authored-by: Nico Felbinger <26925347+felbinger@users.noreply.github.com>

maintainers: add plrigaux

sysd-manager: init at 2.20.10

add the check for testing

sysd-manager: init at 2.20.10

fix format
---
 maintainers/maintainer-list.nix          |   5 ++
 pkgs/by-name/sy/sysd-manager/package.nix | 105 +++++++++++++++++++++++
 2 files changed, 110 insertions(+)
 create mode 100644 pkgs/by-name/sy/sysd-manager/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 3df1f85c9829..23f6701dd1ed 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -22580,6 +22580,11 @@
     github = "plebhash";
     githubId = 147345153;
   };
+  plrigaux = {
+    name = "plrigaux";
+    github = "plrigaux";
+    githubId = 491172;
+  };
   pluiedev = {
     email = "hi@pluie.me";
     github = "pluiedev";
diff --git a/pkgs/by-name/sy/sysd-manager/package.nix b/pkgs/by-name/sy/sysd-manager/package.nix
new file mode 100644
index 000000000000..e527ce3c0241
--- /dev/null
+++ b/pkgs/by-name/sy/sysd-manager/package.nix
@@ -0,0 +1,105 @@
+{
+  lib,
+  rustPlatform,
+  pkg-config,
+  gtk4,
+  libadwaita,
+  gtksourceview5,
+  systemd,
+  gettext,
+  glib,
+  gsettings-desktop-schemas,
+  fetchFromGitHub,
+  wrapGAppsHook4,
+  gnused,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "sysd-manager";
+  version = "2.20.10";
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "plrigaux";
+    repo = "sysd-manager";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-FkqWQ66QdUCo9eXtfwxP5IRB5elZn1F0GtED67fvnyA=";
+  };
+
+  cargoLock.lockFile = "${finalAttrs.src}/Cargo.lock";
+
+  nativeBuildInputs = [
+    pkg-config
+    glib
+    wrapGAppsHook4
+  ];
+
+  buildInputs = [
+    gtk4
+    libadwaita
+    gtksourceview5
+    systemd
+    gettext
+    glib
+    gsettings-desktop-schemas
+  ];
+
+  doCheck = true;
+
+  nativeCheckInputs = [ systemd ];
+
+  cargoBuildFlags = [
+    "--features"
+    "default"
+    "--package"
+    "sysd-manager"
+    "--package"
+    "sysd-manager-proxy"
+  ];
+
+  postBuild = ''
+    cargo run -p transtools -- packfiles
+    cargo run -p transtools -- mo
+  '';
+
+  postInstall =
+    let
+      conf_file = "$out/share/dbus-1/system.d/io.github.plrigaux.SysDManager.conf";
+      service_file = "$out/lib/systemd/system/sysd-manager-proxy.service";
+    in
+    ''
+
+      install -Dm644 data/icons/hicolor/scalable/apps/io.github.plrigaux.sysd-manager.svg  "$out/share/icons/hicolor/scalable/apps/io.github.plrigaux.sysd-manager.svg"
+      install -Dm644 target/loc/io.github.plrigaux.sysd-manager.desktop $out/share/applications/io.github.plrigaux.sysd-manager.desktop
+      install -Dm644 target/loc/io.github.plrigaux.sysd-manager.metainfo.xml $out/share/metainfo/io.github.plrigaux.sysd-manager.metainfo.xml
+      install -Dm644 data/schemas/io.github.plrigaux.sysd-manager.gschema.xml -t $out/share/gsettings-schemas/$name/glib-2.0/schemas
+      glib-compile-schemas $out/share/gsettings-schemas/$name/glib-2.0/schemas/
+
+      install -Dm644 sysd-manager-proxy/data/io.github.plrigaux.SysDManager.conf "${conf_file}"
+      install -Dm644 target/loc/io.github.plrigaux.SysDManager.policy $out/share/polkit-1/actions/io.github.plrigaux.SysDManager.policy
+      install -Dm644 sysd-manager-proxy/data/50-io.github.plrigaux.SysDManager.rules $out/share/polkit-1/rules.d/50-io.github.plrigaux.SysDManager.rules
+      install -Dm644 sysd-manager-proxy/data/sysd-manager-proxy.service "${service_file}"
+
+
+      substituteInPlace "${conf_file}" "${service_file}" \
+        --replace-quiet '{BUS_NAME}' 'io.github.plrigaux.SysDManager' \
+        --replace-quiet '{DESTINATION}' 'io.github.plrigaux.SysDManager' \
+        --replace-quiet '{INTERFACE}' 'io.github.plrigaux.SysDManager' \
+        --replace-quiet '{ENVIRONMENT}' "" \
+        --replace-quiet '{EXECUTABLE}' "$out/bin/sysd-manager-proxy" \
+        --replace-quiet '{INTERFACE}' 'io.github.plrigaux.SysDManager' \
+        --replace-quiet '{SERVICE_ID}' 'sysd-manager-proxy'
+
+      cp -r "./target/locale" "$out/share/"
+    '';
+
+  meta = {
+    description = "A systemd GUI to manage service, timer, socket and other units.";
+    homepage = "https://github.com/plrigaux/sysd-manager";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ plrigaux ];
+    platforms = lib.platforms.linux;
+    mainProgram = "sysd-manager";
+  };
+})
