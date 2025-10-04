From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ticketbooth: init at 1.2.0
Date: Sat, 04 Oct 2025 21:49:49 +0000
Message-ID: <448645.patch.40d65767fab9@nixpkgs.nixlore.dev>
In-Reply-To: <448645@nixpkgs.nixlore.dev>
References: <448645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448645/commits/40d65767fab9bd171a7af8ab605c19f563a33736
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/ticketbooth/package.nix | 69 +++++++++++++++++++++++++
 1 file changed, 69 insertions(+)
 create mode 100644 pkgs/by-name/ti/ticketbooth/package.nix

diff --git a/pkgs/by-name/ti/ticketbooth/package.nix b/pkgs/by-name/ti/ticketbooth/package.nix
new file mode 100644
index 000000000000..0229ff0eea76
--- /dev/null
+++ b/pkgs/by-name/ti/ticketbooth/package.nix
@@ -0,0 +1,69 @@
+{
+  appstream,
+  blueprint-compiler,
+  desktop-file-utils,
+  fetchFromGitHub,
+  gettext,
+  glib,
+  gtk4,
+  lib,
+  libadwaita,
+  meson,
+  ninja,
+  nix-update-script,
+  pkg-config,
+  python3Packages,
+  wrapGAppsHook4,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "ticketbooth";
+  version = "1.2.0";
+  pyproject = false;
+
+  src = fetchFromGitHub {
+    owner = "aleiepure";
+    repo = "ticketbooth";
+    tag = "v${version}";
+    hash = "sha256-eP5wYNusBcQLMu4MljfcO9QLY74v5Sb8gITx5dDVLpM=";
+  };
+
+  nativeBuildInputs = [
+    appstream # for appstreamcli
+    blueprint-compiler
+    desktop-file-utils # for desktop-file-validate
+    gettext # for msgfmt
+    glib # for glib-compile-schemas
+    gtk4 # for gtk4-update-icon-cache
+    meson
+    ninja
+    pkg-config
+    wrapGAppsHook4
+  ];
+
+  mesonFlags = [
+    (lib.mesonBool "prerelease" false)
+  ];
+
+  buildInputs = [
+    libadwaita
+  ];
+
+  dependencies = with python3Packages; [
+    pillow
+    pygobject3
+    tmdbsimple
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    changelog = "https://github.com/aleiepure/ticketbooth/releases/tag/${src.tag}";
+    description = "Keep track of your favorite shows";
+    homepage = "https://github.com/aleiepure/ticketbooth";
+    license = lib.licenses.gpl3Plus;
+    mainProgram = "ticketbooth";
+    maintainers = [ lib.maintainers.dotlambda ];
+    platforms = lib.platforms.linux;
+  };
+}
