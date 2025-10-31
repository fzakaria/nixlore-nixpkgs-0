From: "Marcel" <me@m4rc3l.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] karere: init at 0.9.4
Date: Fri, 31 Oct 2025 12:35:31 +0000
Message-ID: <457226.patch.cc559b7bb0be@nixpkgs.nixlore.dev>
In-Reply-To: <457226@nixpkgs.nixlore.dev>
References: <457226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457226/commits/cc559b7bb0be44ab532122bef8a4ce769287a896
X-GitHub-Login: MarcelCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/karere/package.nix | 58 ++++++++++++++++++++++++++++++
 1 file changed, 58 insertions(+)
 create mode 100644 pkgs/by-name/ka/karere/package.nix

diff --git a/pkgs/by-name/ka/karere/package.nix b/pkgs/by-name/ka/karere/package.nix
new file mode 100644
index 000000000000..1a28df71813d
--- /dev/null
+++ b/pkgs/by-name/ka/karere/package.nix
@@ -0,0 +1,58 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  vala,
+  meson,
+  ninja,
+  pkg-config,
+  wrapGAppsHook4,
+  blueprint-compiler,
+  desktop-file-utils,
+  appstream,
+  gtk4,
+  libadwaita,
+  webkitgtk_6_0,
+  json-glib,
+  libgee,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "karere";
+  version = "0.9.4";
+
+  src = fetchFromGitHub {
+    owner = "tobagin";
+    repo = "karere";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-qfBAA9PFXqU+hS9evsX8898ysE58IcZz3df4kVsnaa8=";
+  };
+
+  nativeBuildInputs = [
+    vala
+    meson
+    ninja
+    pkg-config
+    wrapGAppsHook4
+    blueprint-compiler
+    desktop-file-utils
+    appstream
+  ];
+
+  buildInputs = [
+    gtk4
+    libadwaita
+    webkitgtk_6_0
+    json-glib
+    libgee
+  ];
+
+  meta = {
+    description = "Gtk4 Whatsapp client";
+    homepage = "https://github.com/tobagin/karere";
+    changelog = "https://github.com/tobagin/karere/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ marcel ];
+    mainProgram = "karere";
+  };
+})
