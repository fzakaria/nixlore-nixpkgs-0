From: "Peter Retzlaff" <pe.retzlaff@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] squirreldisk: init at 2.6.1
Date: Thu, 29 Oct 2026 22:28:56 +0000
Message-ID: <580707.patch.a743818aa4c5@nixpkgs.nixlore.dev>
In-Reply-To: <580707@nixpkgs.nixlore.dev>
References: <580707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580707/commits/a743818aa4c5caee78199defcecbb0a87ede6c86
X-GitHub-Login: peret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sq/squirreldisk/package.nix | 54 ++++++++++++++++++++++++
 pkgs/top-level/aliases.nix               |  1 -
 2 files changed, 54 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/sq/squirreldisk/package.nix

diff --git a/pkgs/by-name/sq/squirreldisk/package.nix b/pkgs/by-name/sq/squirreldisk/package.nix
new file mode 100644
index 000000000000..eb769f369200
--- /dev/null
+++ b/pkgs/by-name/sq/squirreldisk/package.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  stdenv,
+
+  alsa-lib,
+  autoPatchelfHook,
+  fetchFromGitHub,
+  libgcc,
+  libGL,
+  libx11,
+  libxkbcommon,
+  pkg-config,
+  rustPlatform,
+  wayland,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "squirreldisk";
+  version = "v2.6.1";
+
+  src = fetchFromGitHub {
+    owner = "adileo";
+    repo = "squirreldisk";
+    tag = finalAttrs.version;
+    hash = "sha256-SyPxZPZso6gnu0xesD70FtFtDP9hrJk8DdtDzLzg6ys=";
+  };
+
+  cargoHash = "sha256-A4xRYpxjl2dF3PGag21hAKOZtJQjI9cLsCLnhSvTGUE=";
+
+  nativeBuildInputs = lib.optionals stdenv.hostPlatform.isLinux [
+    autoPatchelfHook
+    pkg-config
+  ];
+
+  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
+    alsa-lib.dev
+    libgcc
+  ];
+
+  runtimeDependencies = lib.optionals stdenv.hostPlatform.isLinux [
+    wayland
+    libxkbcommon
+    libx11
+    libGL
+  ];
+
+  meta = {
+    description = "Free, open-source disk usage analyzer for macOS, Windows and Linux";
+    homepage = "https://www.squirreldisk.com/";
+    mainProgram = "squirreldisk";
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [ peret ];
+  };
+})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 8e305356d650..fd77fe4c3996 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2546,7 +2546,6 @@ mapAliases {
   sqlitestudio = warnAlias "`sqlitestudio` has been renamed to `letos` by upstream in v4.0.0. See https://github.com/pawelsalawa/letos/issues/5441 for more." letos; # Added 2026-09-01
   sqlitestudio-plugins = warnAlias "`sqlitestudio-plugins` has been renamed to `letos-plugins` by upstream in v4.0.0. See https://github.com/pawelsalawa/letos/issues/5441 for more." letos-plugins; # Added 2026-09-01
   squashfsTools = squashfs-tools; # Added 2026-07-05
-  squirreldisk = throw "'squirreldisk' has been removed as it depended on webkitgtk 4.0"; # Added 2026-06-07
   src = throw "The \"src\" package has been renamed to \"simple-revision-control\". If you encounter this error and did not intend to use that package you may have a falsely constructed overlay."; # Added 2025-11-19
   ssh-ashkpass-fullscreen = throw "'ssh-askpass-fullscreen' has been removed as it depended on the deprecated GTK2 engine."; # Added 2026-08-03
   ssh-openpgpg-auth = throw "'ssh-openpgpg-auth' has been removed as it is no longer maintained."; # Added 2026-10-23
