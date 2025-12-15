From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chronograph: init at 5.3.1
Date: Mon, 15 Dec 2025 16:10:45 +0000
Message-ID: <471063.patch.c372186337a4@nixpkgs.nixlore.dev>
In-Reply-To: <471063@nixpkgs.nixlore.dev>
References: <471063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471063/commits/c372186337a4374e4af488cf48abde894c9ba7cb
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chronograph/package.nix | 69 +++++++++++++++++++++++++
 1 file changed, 69 insertions(+)
 create mode 100644 pkgs/by-name/ch/chronograph/package.nix

diff --git a/pkgs/by-name/ch/chronograph/package.nix b/pkgs/by-name/ch/chronograph/package.nix
new file mode 100644
index 000000000000..df9e77724753
--- /dev/null
+++ b/pkgs/by-name/ch/chronograph/package.nix
@@ -0,0 +1,69 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  meson,
+  ninja,
+  pkg-config,
+  blueprint-compiler,
+  desktop-file-utils,
+  wrapGAppsHook4,
+  libadwaita,
+  gst_all_1,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "chronograph";
+  version = "5.3.1";
+  pyproject = false; # Built with meson
+
+  src = fetchFromGitHub {
+    owner = "Dzheremi2";
+    repo = "Chronograph";
+    tag = "v${version}";
+    hash = "sha256-xSvlvDXKJaL4sKQE+h9XkffFm3/1rHROlGxZgerBlNg=";
+  };
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+    blueprint-compiler
+    desktop-file-utils
+    wrapGAppsHook4
+  ];
+
+  buildInputs = [
+    libadwaita
+    gst_all_1.gstreamer
+    gst_all_1.gst-plugins-base
+    gst_all_1.gst-plugins-good
+    gst_all_1.gst-plugins-bad
+    gst_all_1.gst-plugins-ugly
+  ];
+
+  dependencies = with python3Packages; [
+    pygobject3
+    pyyaml
+    mutagen
+    pillow
+    magic
+    httpx
+    requests
+  ];
+
+  dontWrapGApps = true;
+
+  preFixup = ''
+    makeWrapperArgs+=(''${gappsWrapperArgs[@]})
+  '';
+
+  meta = {
+    description = "Sync lyrics of your loved songs";
+    homepage = "https://github.com/Dzheremi2/Chronograph";
+    license = lib.licenses.gpl3Plus;
+    mainProgram = "chronograph";
+    maintainers = with lib.maintainers; [ aleksana ];
+    platforms = lib.platforms.linux;
+  };
+}
