From: "Kyle Baedke" <kylebaedke@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] wselector: init at 0.2.0
Date: Sat, 01 Aug 2026 00:24:10 +0000
Message-ID: <547938.patch.2002998370cd@nixpkgs.nixlore.dev>
In-Reply-To: <547938@nixpkgs.nixlore.dev>
References: <547938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547938/commits/2002998370cd9cf1ed18d70be8fe287f3b1ab5e7
X-GitHub-Login: KY0000l
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ws/wselector/package.nix | 62 +++++++++++++++++++++++++++
 1 file changed, 62 insertions(+)
 create mode 100644 pkgs/by-name/ws/wselector/package.nix

diff --git a/pkgs/by-name/ws/wselector/package.nix b/pkgs/by-name/ws/wselector/package.nix
new file mode 100644
index 000000000000..a46ca5c5e453
--- /dev/null
+++ b/pkgs/by-name/ws/wselector/package.nix
@@ -0,0 +1,62 @@
+{
+  fetchFromGitHub,
+  gdk-pixbuf,
+  glib,
+  gobject-introspection,
+  gtk4,
+  lib,
+  libadwaita,
+  pango,
+  python3Packages,
+  wrapGAppsHook4,
+  xdg-utils,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "wselector";
+  version = "0.2.0";
+  __structuredAttrs = true;
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "Cookiiieee";
+    repo = "WSelector";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-crsPE71pG8kdeO6NDyqxCENxX/Jgmr3rPRU4dwlIpgg=";
+  };
+
+  build-system = with python3Packages; [
+    setuptools
+  ];
+
+  nativeBuildInputs = [
+    wrapGAppsHook4
+    gobject-introspection
+  ];
+
+  buildInputs = [
+    gtk4
+    libadwaita
+    glib
+    gdk-pixbuf
+    pango
+    xdg-utils
+  ];
+
+  dependencies = with python3Packages; [
+    pygobject3
+    requests
+    beautifulsoup4
+    psutil
+  ];
+
+  meta = {
+    description = "Modern GTK4/Libadwaita wallpaper browser for Wallhaven.cc";
+    homepage = "https://github.com/Cookiiieee/WSelector";
+    changelog = "https://github.com/Cookiiieee/WSelector/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ kyleb ];
+    mainProgram = "wselector";
+    platforms = lib.platforms.linux;
+  };
+})
