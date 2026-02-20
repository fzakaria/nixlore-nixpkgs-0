From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] wireplumber: move to by-name
Date: Fri, 20 Feb 2026 15:12:14 +0000
Message-ID: <492490.patch.476c5c5957c5@nixpkgs.nixlore.dev>
In-Reply-To: <492490@nixpkgs.nixlore.dev>
References: <492490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492490/commits/476c5c5957c566d3aa6fe28c041065512d1b193f
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wi/wireplumber/package.nix       | 95 +++++++++++++++++++
 .../libraries/pipewire/wireplumber.nix        | 95 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 95 insertions(+), 97 deletions(-)
 create mode 100644 pkgs/by-name/wi/wireplumber/package.nix
 delete mode 100644 pkgs/development/libraries/pipewire/wireplumber.nix

diff --git a/pkgs/by-name/wi/wireplumber/package.nix b/pkgs/by-name/wi/wireplumber/package.nix
new file mode 100644
index 000000000000..f091ff12e618
--- /dev/null
+++ b/pkgs/by-name/wi/wireplumber/package.nix
@@ -0,0 +1,95 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  nix-update-script,
+  # base build deps
+  meson,
+  pkg-config,
+  ninja,
+  # docs build deps
+  python3,
+  doxygen,
+  graphviz,
+  # GI build deps
+  gobject-introspection,
+  # runtime deps
+  glib,
+  systemd,
+  lua5_4,
+  pipewire,
+  # options
+  enableDocs ? true,
+  enableGI ? true,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "wireplumber";
+  version = "0.5.13";
+
+  outputs = [
+    "out"
+    "dev"
+  ]
+  ++ lib.optional enableDocs "doc";
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    owner = "pipewire";
+    repo = "wireplumber";
+    rev = version;
+    hash = "sha256-iQpMT01mRroaA48spA11zdb47L5AcVmigE4nJuJRaUo=";
+  };
+
+  nativeBuildInputs = [
+    meson
+    pkg-config
+    ninja
+  ]
+  ++ lib.optionals enableDocs [
+    graphviz
+  ]
+  ++ lib.optionals enableGI [
+    gobject-introspection
+  ]
+  ++ lib.optionals (enableDocs || enableGI) [
+    doxygen
+    (python3.pythonOnBuildForHost.withPackages (
+      ps:
+      with ps;
+      lib.optionals enableDocs [
+        sphinx
+        sphinx-rtd-theme
+        breathe
+      ]
+      ++ lib.optionals enableGI [ lxml ]
+    ))
+  ];
+
+  buildInputs = [
+    glib
+    systemd
+    lua5_4
+    pipewire
+  ];
+
+  mesonFlags = [
+    (lib.mesonBool "system-lua" true)
+    (lib.mesonEnable "elogind" false)
+    (lib.mesonEnable "doc" enableDocs)
+    (lib.mesonEnable "introspection" enableGI)
+    (lib.mesonBool "systemd-system-service" true)
+    (lib.mesonOption "systemd-system-unit-dir" "${placeholder "out"}/lib/systemd/system")
+    (lib.mesonOption "sysconfdir" "/etc")
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Modular session / policy manager for PipeWire";
+    homepage = "https://pipewire.org";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ k900 ];
+  };
+}
diff --git a/pkgs/development/libraries/pipewire/wireplumber.nix b/pkgs/development/libraries/pipewire/wireplumber.nix
deleted file mode 100644
index f091ff12e618..000000000000
--- a/pkgs/development/libraries/pipewire/wireplumber.nix
+++ /dev/null
@@ -1,95 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitLab,
-  nix-update-script,
-  # base build deps
-  meson,
-  pkg-config,
-  ninja,
-  # docs build deps
-  python3,
-  doxygen,
-  graphviz,
-  # GI build deps
-  gobject-introspection,
-  # runtime deps
-  glib,
-  systemd,
-  lua5_4,
-  pipewire,
-  # options
-  enableDocs ? true,
-  enableGI ? true,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "wireplumber";
-  version = "0.5.13";
-
-  outputs = [
-    "out"
-    "dev"
-  ]
-  ++ lib.optional enableDocs "doc";
-
-  src = fetchFromGitLab {
-    domain = "gitlab.freedesktop.org";
-    owner = "pipewire";
-    repo = "wireplumber";
-    rev = version;
-    hash = "sha256-iQpMT01mRroaA48spA11zdb47L5AcVmigE4nJuJRaUo=";
-  };
-
-  nativeBuildInputs = [
-    meson
-    pkg-config
-    ninja
-  ]
-  ++ lib.optionals enableDocs [
-    graphviz
-  ]
-  ++ lib.optionals enableGI [
-    gobject-introspection
-  ]
-  ++ lib.optionals (enableDocs || enableGI) [
-    doxygen
-    (python3.pythonOnBuildForHost.withPackages (
-      ps:
-      with ps;
-      lib.optionals enableDocs [
-        sphinx
-        sphinx-rtd-theme
-        breathe
-      ]
-      ++ lib.optionals enableGI [ lxml ]
-    ))
-  ];
-
-  buildInputs = [
-    glib
-    systemd
-    lua5_4
-    pipewire
-  ];
-
-  mesonFlags = [
-    (lib.mesonBool "system-lua" true)
-    (lib.mesonEnable "elogind" false)
-    (lib.mesonEnable "doc" enableDocs)
-    (lib.mesonEnable "introspection" enableGI)
-    (lib.mesonBool "systemd-system-service" true)
-    (lib.mesonOption "systemd-system-unit-dir" "${placeholder "out"}/lib/systemd/system")
-    (lib.mesonOption "sysconfdir" "/etc")
-  ];
-
-  passthru.updateScript = nix-update-script { };
-
-  meta = {
-    description = "Modular session / policy manager for PipeWire";
-    homepage = "https://pipewire.org";
-    license = lib.licenses.mit;
-    platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ k900 ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index abc2be36691b..cd29b49308c6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5284,8 +5284,6 @@ with pkgs;
 
   pipx = with python3.pkgs; toPythonApplication pipx;
 
-  wireplumber = callPackage ../development/libraries/pipewire/wireplumber.nix { };
-
   racket-minimal = callPackage ../by-name/ra/racket/minimal.nix {
     stdenv = stdenvAdapters.makeStaticLibraries stdenv;
   };
