From: "Michael Evans" <michaelgrahamevans@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sudoku: init at 1.6.1
Date: Fri, 20 Mar 2026 12:05:48 +0000
Message-ID: <501608.patch.a3b4f9087f02@nixpkgs.nixlore.dev>
In-Reply-To: <501608@nixpkgs.nixlore.dev>
References: <501608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501608/commits/a3b4f9087f02f08a362a40df7102910f3d6c2940
X-GitHub-Login: michaelgrahamevans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/su/sudoku/package.nix | 54 ++++++++++++++++++++++++++++++
 1 file changed, 54 insertions(+)
 create mode 100644 pkgs/by-name/su/sudoku/package.nix

diff --git a/pkgs/by-name/su/sudoku/package.nix b/pkgs/by-name/su/sudoku/package.nix
new file mode 100644
index 000000000000..7895288abf58
--- /dev/null
+++ b/pkgs/by-name/su/sudoku/package.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  blueprint-compiler,
+  desktop-file-utils,
+  fetchFromGitHub,
+  gtk4,
+  libadwaita,
+  meson,
+  ninja,
+  python3,
+  stdenv,
+  wrapGAppsHook4,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "sudoku";
+  version = "1.6.1";
+
+  src = fetchFromGitHub {
+    owner = "sepehr-rs";
+    repo = "Sudoku";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-xO/UlRGkfFwU8IGA5e5/wRHbWgMqXW/IDHL4GzwFDjk=";
+  };
+
+  nativeBuildInputs = [
+    blueprint-compiler
+    desktop-file-utils
+    meson
+    ninja
+    wrapGAppsHook4
+  ];
+
+  buildInputs = [
+    gtk4
+    libadwaita
+    (python3.withPackages (
+      ps: with ps; [
+        pygobject3
+        sudoku-engine
+      ]
+    ))
+  ];
+
+  meta = {
+    description = "A modern Sudoku app built with Python, GTK4 and libadwaita";
+    changelog = "https://github.com/sepehr-rs/Sudoku/releases/tag/v${finalAttrs.version}";
+    homepage = "https://github.com/sepehr-rs/Sudoku";
+    license = lib.licenses.gpl3Plus;
+    teams = [ lib.teams.gnome-circle ];
+    mainProgram = "sudokugame";
+    platforms = lib.platforms.all;
+  };
+})
