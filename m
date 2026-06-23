From: "yvnth" <yvnth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mango: rename from mangowc
Date: Tue, 23 Jun 2026 08:16:31 +0000
Message-ID: <534515.patch.c930c98d263b@nixpkgs.nixlore.dev>
In-Reply-To: <534515@nixpkgs.nixlore.dev>
References: <534515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534515/commits/c930c98d263bc5f4a4162c2152987b31cee06e2e
X-GitHub-Login: yvnth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mango/package.nix   | 85 +++++++++++++++++++++++++++++
 pkgs/by-name/ma/mangowc/package.nix | 83 ----------------------------
 pkgs/top-level/aliases.nix          |  1 +
 3 files changed, 86 insertions(+), 83 deletions(-)
 create mode 100644 pkgs/by-name/ma/mango/package.nix
 delete mode 100644 pkgs/by-name/ma/mangowc/package.nix

diff --git a/pkgs/by-name/ma/mango/package.nix b/pkgs/by-name/ma/mango/package.nix
new file mode 100644
index 000000000000..775bf111216a
--- /dev/null
+++ b/pkgs/by-name/ma/mango/package.nix
@@ -0,0 +1,85 @@
+{
+  cjson,
+  lib,
+  libx11,
+  libinput,
+  libxcb,
+  libxkbcommon,
+  pcre2,
+  pixman,
+  pkg-config,
+  stdenv,
+  fetchFromGitHub,
+  wayland,
+  wayland-protocols,
+  wayland-scanner,
+  libxcb-wm,
+  xwayland,
+  enableXWayland ? true,
+  meson,
+  ninja,
+  scenefx,
+  wlroots_0_19,
+  libGL,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  __structuredAttrs = true;
+  strictDeps = true;
+  pname = "mango";
+  version = "0.14.4";
+
+  src = fetchFromGitHub {
+    owner = "mangowm";
+    repo = "mango";
+    tag = finalAttrs.version;
+    hash = "sha256-WfQNALT+8ZbjZG2co1tz2dZZZw1tcU5ynuFe+vVMbV0=";
+  };
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+    wayland-scanner
+  ];
+
+  buildInputs = [
+    cjson
+    libinput
+    libxcb
+    libxkbcommon
+    pcre2
+    pixman
+    wayland
+    wayland-protocols
+    wlroots_0_19
+    scenefx
+    libGL
+  ]
+  ++ lib.optionals enableXWayland [
+    libx11
+    libxcb-wm
+    xwayland
+  ];
+
+  mesonFlags = [
+    (lib.mesonEnable "xwayland" enableXWayland)
+  ];
+
+  passthru = {
+    providedSessions = [
+      "mango"
+    ];
+  };
+
+  meta = {
+    mainProgram = "mango";
+    description = "Lightweight and feature-rich Wayland compositor based on dwl";
+    homepage = "https://mangowm.github.io";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [
+      hustlerone
+      yvnth
+    ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/by-name/ma/mangowc/package.nix b/pkgs/by-name/ma/mangowc/package.nix
deleted file mode 100644
index b691f96d8ed0..000000000000
--- a/pkgs/by-name/ma/mangowc/package.nix
+++ /dev/null
@@ -1,83 +0,0 @@
-{
-  cjson,
-  lib,
-  libx11,
-  libinput,
-  libxcb,
-  libxkbcommon,
-  pcre2,
-  pixman,
-  pkg-config,
-  stdenv,
-  fetchFromGitHub,
-  wayland,
-  wayland-protocols,
-  wayland-scanner,
-  libxcb-wm,
-  xwayland,
-  enableXWayland ? true,
-  meson,
-  ninja,
-  scenefx,
-  wlroots_0_19,
-  libGL,
-}:
-stdenv.mkDerivation (finalAttrs: {
-  pname = "mangowc";
-  version = "0.14.4";
-
-  src = fetchFromGitHub {
-    owner = "mangowm";
-    repo = "mango";
-    tag = finalAttrs.version;
-    hash = "sha256-WfQNALT+8ZbjZG2co1tz2dZZZw1tcU5ynuFe+vVMbV0=";
-  };
-
-  nativeBuildInputs = [
-    meson
-    ninja
-    pkg-config
-    wayland-scanner
-  ];
-
-  buildInputs = [
-    cjson
-    libinput
-    libxcb
-    libxkbcommon
-    pcre2
-    pixman
-    wayland
-    wayland-protocols
-    wlroots_0_19
-    scenefx
-    libGL
-  ]
-  ++ lib.optionals enableXWayland [
-    libx11
-    libxcb-wm
-    xwayland
-  ];
-
-  mesonFlags = [
-    (lib.mesonEnable "xwayland" enableXWayland)
-  ];
-
-  passthru = {
-    providedSessions = [
-      "mango"
-    ];
-  };
-
-  meta = {
-    mainProgram = "mango";
-    description = "Lightweight and feature-rich Wayland compositor based on dwl";
-    homepage = "https://mangowm.github.io";
-    license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [
-      hustlerone
-      yvnth
-    ];
-    platforms = lib.platforms.linux;
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index b31726dc2518..54300b0c53c8 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1463,6 +1463,7 @@ mapAliases {
   mailnagWithPlugins = throw "mailnagWithPlugins has been removed because mailnag has been marked as broken since 2022."; # Added 2025-10-12
   makeOverridable = warnAlias "'makeOverridable' has been removed from pkgs, use `lib.makeOverridable` instead" lib.makeOverridable; # Added 2025-10-30
   manaplus = throw "manaplus has been removed, as it was broken"; # Added 2025-08-25
+  mangowc = throw "'mangowc' has been renamed to 'mango'"; # Added 2026-06-23
   manrope = throw "'manrope' has been removed because its source has been pulled"; # Added 2025-12-20
   mariadb-client = throw "mariadb-client has been renamed to mariadb.client"; # Converted to throw 2025-10-26
   marwaita-manjaro = throw "'marwaita-manjaro' has been renamed to/replaced by 'marwaita-teal'"; # Converted to throw 2025-10-27
