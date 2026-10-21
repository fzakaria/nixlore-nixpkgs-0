From: =?utf-8?q?=E7=8B=90=E8=8E=89?= <24633616+Kihara777@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] obs-bilibili-stream: init at 2.1.5
Date: Wed, 21 Oct 2026 04:16:19 +0000
Message-ID: <576672.patch.205a717436d7@nixpkgs.nixlore.dev>
In-Reply-To: <576672@nixpkgs.nixlore.dev>
References: <576672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576672/commits/205a717436d74de5500d27eaabdeebca2eb32394
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bilibili streaming plugin for OBS Studio: adds Bilibili as a streaming
target and a dialog for managing streams, linking against obs-frontend-api.

Both build options default to OFF in upstream's CMakeLists.txt but are enabled
in its CMakePresets.json, so they are passed explicitly through lib.cmakeBool;
without them the Qt headers or libobs-frontend-api are missing.

__structuredAttrs is enabled (the documented preferred default). It changes the
output path but not the produced files: the .so is byte-identical, as are
config.json and en-US.ini.

Upstream's CMake installs the plugin twice; the copy under obs-plugins/64bit/
is not the one the OBS wrapper reads, so it is dropped.

Assisted-by: DeepSeek Harness (DeepSeek-V41-Flash)
(cherry picked from commit 7941e7a7854a4243fc07de6ad2f6a9564906c302)
---
 .../plugins/obs-bilibili-stream.nix           | 59 +++++++++++++++++++
 1 file changed, 59 insertions(+)
 create mode 100644 pkgs/applications/video/obs-studio/plugins/obs-bilibili-stream.nix

diff --git a/pkgs/applications/video/obs-studio/plugins/obs-bilibili-stream.nix b/pkgs/applications/video/obs-studio/plugins/obs-bilibili-stream.nix
new file mode 100644
index 000000000000..d1b4f0777ad0
--- /dev/null
+++ b/pkgs/applications/video/obs-studio/plugins/obs-bilibili-stream.nix
@@ -0,0 +1,59 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  obs-studio,
+  curl,
+  qt6,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "obs-bilibili-stream";
+  version = "2.1.5";
+
+  src = fetchFromGitHub {
+    owner = "Zarosmm";
+    repo = "obs-bilibili-stream";
+    tag = finalAttrs.version;
+    hash = "sha256-cFIPbOHhafsH1YLV8wqnRZF+df3K/cEWP6h6KuZsqNc=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [ cmake ];
+
+  buildInputs = [
+    obs-studio
+    curl
+    qt6.qtbase
+  ];
+
+  # https://github.com/Zarosmm/obs-bilibili-stream/blob/2.1.5/CMakePresets.json#L12-L15
+  cmakeFlags = [
+    (lib.cmakeBool "ENABLE_FRONTEND_API" true)
+    (lib.cmakeBool "ENABLE_QT" true)
+  ];
+
+  # The plugin ships a Qt dialog but OBS resolves the Qt libraries itself, so
+  # wrapping the plugin would be wrong.
+  dontWrapQtApps = true;
+
+  # Upstream's CMake installs the plugin twice: into lib/obs-plugins/ (the
+  # layout the OBS wrapper reads, via OBS_PLUGINS_PATH) and into
+  # obs-plugins/64bit/ (OBS's own default prefix). The second copy is unused
+  # here and only adds weight and confusion, so drop it.
+  postInstall = ''
+    rm -rf "$out/obs-plugins"
+  '';
+
+  meta = {
+    description = "Bilibili streaming plugin for OBS Studio";
+    homepage = "https://github.com/Zarosmm/obs-bilibili-stream";
+    changelog = "https://github.com/Zarosmm/obs-bilibili-stream/releases/tag/${finalAttrs.version}";
+    license = lib.licenses.gpl2Only;
+    inherit (obs-studio.meta) platforms;
+    maintainers = with lib.maintainers; [ kitsunori ];
+  };
+})
