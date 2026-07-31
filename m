From: "Kyle Baedke" <kylebaedke@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wselector: init at 0.2.0
Date: Fri, 31 Jul 2026 23:04:32 +0000
Message-ID: <547923.patch.f267971cf6e4@nixpkgs.nixlore.dev>
In-Reply-To: <547923@nixpkgs.nixlore.dev>
References: <547923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547923/commits/f267971cf6e49490c698c20897165d2512e593de
X-GitHub-Login: KY0000l
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix       |  6 +++
 pkgs/by-name/ws/wselector/package.nix | 62 +++++++++++++++++++++++++++
 2 files changed, 68 insertions(+)
 create mode 100644 pkgs/by-name/ws/wselector/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 6501b3cbcadc..ee8369f5a63a 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -15456,6 +15456,12 @@
     github = "kyehn";
     githubId = 228304369;
   };
+  kyleb = {
+    name = "Kyle B";
+    email = "kylebaedke@protonmail.com";
+    github = "KY0000l";
+    githubId = 154401695;
+  };
   kylecarbs = {
     name = "Kyle Carberry";
     email = "kyle@carberry.com";
diff --git a/pkgs/by-name/ws/wselector/package.nix b/pkgs/by-name/ws/wselector/package.nix
new file mode 100644
index 000000000000..5c69762fa261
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
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "wselector";
+  version = "0.2.0";
+  pyproject = true;
+  src = fetchFromGitHub {
+    owner = "Cookiiieee";
+    repo = "WSelector";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-crsPE71pG8kdeO6NDyqxCENxX/Jgmr3rPRU4dwlIpgg=";
+  };
+  build-system = [
+    python3Packages.setuptools
+  ];
+  nativeBuildInputs = [
+    wrapGAppsHook4
+    gobject-introspection
+  ];
+  buildInputs = [
+    gtk4
+    libadwaita
+    glib
+    gdk-pixbuf
+    pango
+  ];
+  dependencies = with python3Packages; [
+    pygobject3
+    requests
+    beautifulsoup4
+    psutil
+  ];
+  pythonImportsCheck = [ ];
+  makeWrapperArgs = [
+    "--prefix PATH : ${
+      lib.makeBinPath [
+        glib
+        xdg-utils
+      ]
+    }"
+  ];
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
