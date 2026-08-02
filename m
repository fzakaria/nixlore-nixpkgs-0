From: "yaaaarn" <git@yarncat.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] catgirldownloader: init at 0.5
Date: Sun, 02 Aug 2026 06:57:51 +0000
Message-ID: <548341.patch.6cd3e717ef73@nixpkgs.nixlore.dev>
In-Reply-To: <548341@nixpkgs.nixlore.dev>
References: <548341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548341/commits/6cd3e717ef7308ab7759a6b0d042e45387cedc97
X-GitHub-Login: yaaaarn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/catgirldownloader/package.nix | 56 +++++++++++++++++++
 1 file changed, 56 insertions(+)
 create mode 100644 pkgs/by-name/ca/catgirldownloader/package.nix

diff --git a/pkgs/by-name/ca/catgirldownloader/package.nix b/pkgs/by-name/ca/catgirldownloader/package.nix
new file mode 100644
index 000000000000..9c9a542d9c5e
--- /dev/null
+++ b/pkgs/by-name/ca/catgirldownloader/package.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  fetchFromGitHub,
+  python3Packages,
+  gtk4,
+  libadwaita,
+  gobject-introspection,
+  wrapGAppsHook4,
+  meson,
+  ninja,
+  pkg-config,
+  gettext,
+  desktop-file-utils,
+}:
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "catgirldownloader";
+  version = "0.5";
+
+  __structuredAttrs = true;
+  pyproject = false;
+
+  src = fetchFromGitHub {
+    owner = "NyarchLinux";
+    repo = "CatgirlDownloader";
+    tag = finalAttrs.version;
+    hash = "sha256-+RyQOgqPZN3AnVdd5mtgppQ/z51VIEeEsiW2RFTnVbk=";
+  };
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+    desktop-file-utils
+    gettext
+    gobject-introspection
+    wrapGAppsHook4
+  ];
+
+  buildInputs = [
+    gtk4
+    libadwaita
+  ];
+
+  dependencies = with python3Packages; [
+    pygobject3
+    requests
+  ];
+
+  meta = {
+    description = "A GTK4 application that downloads images of catgirl and waifus from multiple sources";
+    homepage = "https://github.com/NyarchLinux/CatgirlDownloader";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ yarn ];
+    platforms = lib.platforms.linux;
+  };
+})
