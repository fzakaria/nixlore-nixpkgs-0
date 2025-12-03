From: "ezratweaver" <ezratweaver@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] adw-bluetooth: init at 1.0.0
Date: Wed, 03 Dec 2025 15:25:47 +0000
Message-ID: <467511.patch.13b97b1b8b57@nixpkgs.nixlore.dev>
In-Reply-To: <467511@nixpkgs.nixlore.dev>
References: <467511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467511/commits/13b97b1b8b576b004a4e9a9c536bb4943d598989
X-GitHub-Login: ezratweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
