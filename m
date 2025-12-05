From: "ezratweaver" <ezratweaver@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] adw-bluetooth: init at 1.0.0
Date: Fri, 05 Dec 2025 15:43:42 +0000
Message-ID: <468151.patch.c8f3348c5eaf@nixpkgs.nixlore.dev>
In-Reply-To: <468151@nixpkgs.nixlore.dev>
References: <468151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468151/commits/c8f3348c5eaf6dc21d911f53c24934b677e1b1b1
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 13b97b1b8b576b004a4e9a9c536bb4943d598989)
---
 pkgs/by-name/ad/adw-bluetooth/package.nix | 49 +++++++++++++++++++++++
 1 file changed, 49 insertions(+)
 create mode 100644 pkgs/by-name/ad/adw-bluetooth/package.nix

diff --git a/pkgs/by-name/ad/adw-bluetooth/package.nix b/pkgs/by-name/ad/adw-bluetooth/package.nix
new file mode 100644
index 000000000000..fde7d2367c9a
--- /dev/null
+++ b/pkgs/by-name/ad/adw-bluetooth/package.nix
@@ -0,0 +1,49 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  meson,
+  ninja,
+  pkg-config,
+  blueprint-compiler,
+  typescript,
+  desktop-file-utils,
+  wrapGAppsHook4,
+  gjs,
+  libadwaita,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "adw-bluetooth";
+  version = "1.0.0";
+
+  src = fetchFromGitHub {
+    owner = "ezratweaver";
+    repo = "adw-bluetooth";
+    tag = finalAttrs.version;
+    hash = "sha256-/KJpB9i6tFDnB3C0tPtJtt8tTDfNftIkHmP1JSVSZNY=";
+  };
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+    blueprint-compiler
+    typescript
+    desktop-file-utils
+    wrapGAppsHook4
+  ];
+
+  buildInputs = [
+    gjs
+    libadwaita
+  ];
+
+  meta = {
+    description = "GNOME Inspired LibAdwaita Bluetooth Applet";
+    homepage = "https://github.com/ezratweaver/adw-bluetooth";
+    license = lib.licenses.gpl3Only;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ ezratweaver ];
+  };
+})
