From: =?utf-8?q?=E6=88=A6=E8=A1=93=E4=BA=BA=E5=BD=A2=EF=BC=A7=EF=BC=94=EF=BC=91?= <152935465+GrG41@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] obs-bilibili-stream: init at 2.1.5
Date: Sun, 11 Oct 2026 18:25:46 +0000
Message-ID: <572912.patch.30e634f1788f@nixpkgs.nixlore.dev>
In-Reply-To: <572912@nixpkgs.nixlore.dev>
References: <572912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572912/commits/30e634f1788f829f7e0cd8e3da09f7a52665a2a3
X-GitHub-Login: GrG41
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bilibili streaming plugin for OBS Studio. It adds Bilibili as a streaming
target and a dialog for managing streams, and links against obs-frontend-api.

Both build options are passed explicitly because they default to OFF in
upstream's CMakeLists.txt while upstream's own CMakePresets.json turns them on:
-DENABLE_QT=ON finds the Qt headers the dialog uses (without it the build fails
with "QMenuBar: No such file or directory"), and -DENABLE_FRONTEND_API=ON links
libobs-frontend-api, which the plugin uses to register its menu entry.

Upstream's CMake installs the plugin twice: into lib/obs-plugins/, which is the
path the OBS wrapper reads via OBS_PLUGINS_PATH, and into obs-plugins/64bit/,
OBS's own default prefix. The second copy is unused here and is removed.

Licence: the project's appstream metadata declares GPL-2.0-only. The LICENSE
file is the stock GPLv2 text and src/plugin-support.{h,c.in} are the unmodified
OBS plugin template with its placeholders unfilled, so the "or any later
version" wording there is boilerplate rather than the author's grant.

Assisted-by: DeepSeek Harness (DeepSeek-V41-Flash)
---
 .../plugins/obs-bilibili-stream.nix           | 69 +++++++++++++++++++
 1 file changed, 69 insertions(+)
 create mode 100644 pkgs/applications/video/obs-studio/plugins/obs-bilibili-stream.nix

diff --git a/pkgs/applications/video/obs-studio/plugins/obs-bilibili-stream.nix b/pkgs/applications/video/obs-studio/plugins/obs-bilibili-stream.nix
new file mode 100644
index 000000000000..52b3603bb934
--- /dev/null
+++ b/pkgs/applications/video/obs-studio/plugins/obs-bilibili-stream.nix
@@ -0,0 +1,69 @@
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
+
+  nativeBuildInputs = [ cmake ];
+
+  buildInputs = [
+    obs-studio
+    curl
+    qt6.qtbase
+  ];
+
+  # Upstream enables both of these in its CMakePresets.json while CMakeLists.txt
+  # defaults them to OFF:
+  #
+  # - ENABLE_QT finds the Qt headers the dialog needs; without it the build fails
+  #   with "QMenuBar: No such file or directory".
+  # - ENABLE_FRONTEND_API links libobs-frontend-api, which the plugin uses to
+  #   register its menu entry; without it that library is missing from NEEDED.
+  cmakeFlags = [
+    "-DENABLE_FRONTEND_API=ON"
+    "-DENABLE_QT=ON"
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
+    # The project's own appstream metadata declares <project_license>GPL-2.0-only</project_license>.
+    # The LICENSE file is the stock GPLv2 text, and src/plugin-support.{h,c.in} are the
+    # unmodified OBS plugin template (placeholders still unfilled), so the "or any later
+    # version" wording there is boilerplate rather than the author's grant.
+    license = lib.licenses.gpl2Only;
+    # A plugin cannot be built where its host cannot: obs-studio has no riscv64.
+    inherit (obs-studio.meta) platforms;
+    maintainers = with lib.maintainers; [ kitsunori ];
+  };
+})
