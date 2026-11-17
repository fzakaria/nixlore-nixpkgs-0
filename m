From: "David Larochette" <david@larochette.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] embroid: init at 0.4.1
Date: Tue, 17 Nov 2026 18:57:49 +0000
Message-ID: <589613.patch.98efdfdd1892@nixpkgs.nixlore.dev>
In-Reply-To: <589613@nixpkgs.nixlore.dev>
References: <589613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589613/commits/98efdfdd1892eb0ac70f0c2a71c95177ff5726f4
X-GitHub-Login: dlarochette
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code:claude-opus-5-5
Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
Claude-Session: https://claude.ai/code/session_01YHuDiyGuTuvVS78S5fmKsF
---
 pkgs/by-name/em/embroid/package.nix | 73 +++++++++++++++++++++++++++++
 1 file changed, 73 insertions(+)
 create mode 100644 pkgs/by-name/em/embroid/package.nix

diff --git a/pkgs/by-name/em/embroid/package.nix b/pkgs/by-name/em/embroid/package.nix
new file mode 100644
index 000000000000..29db4b126c86
--- /dev/null
+++ b/pkgs/by-name/em/embroid/package.nix
@@ -0,0 +1,73 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  cmake,
+  qt6,
+  desktop-file-utils,
+  appstream,
+  brother-pe-core,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "embroid";
+  version = "0.4.1";
+
+  src = fetchFromGitLab {
+    owner = "dlarochette";
+    repo = "embroid";
+    tag = finalAttrs.version;
+    hash = "sha256-l7GfnoedK0mCm0semJJ+w2J/KIhm971KPq1j0HSTXUk=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    cmake
+    qt6.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    brother-pe-core
+    qt6.qtbase
+  ];
+
+  cmakeFlags = [ (lib.cmakeFeature "EMBROID_QT_VERSION" "6") ];
+
+  doCheck = true;
+
+  nativeCheckInputs = [
+    desktop-file-utils
+    appstream
+  ];
+
+  # GUI tests run offscreen and write QSettings to HOME.
+  preCheck = ''
+    export HOME=$TMPDIR QT_QPA_PLATFORM=offscreen
+    desktop-file-validate ../packaging/embroid.desktop
+    appstreamcli validate --no-net ../packaging/io.gitlab.dlarochette.Embroid.metainfo.xml
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Qt application for Brother embroidery cards and designs";
+    longDescription = ''
+      Embroid replaces PED-Basic on Linux: browse embroidery designs (PES, PEC,
+      DST, EXP, JEF, VP3, XXX, G-code) with thumbnails, preview them in the hoop
+      at actual size with a stitch simulation, move, rotate, mirror, scale,
+      print and export them, compose, write, read, back up and restore Brother
+      embroidery cards with the USB card writer (04f9:2100), and send G-code to
+      DIY embroidery machines. On NixOS, add brother-pe-core to
+      services.udev.packages for access to the reader.
+    '';
+    homepage = "https://gitlab.com/dlarochette/embroid";
+    changelog = "https://gitlab.com/dlarochette/embroid/-/releases/${finalAttrs.version}";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ dlarochette ];
+    mainProgram = "embroid";
+    platforms = lib.platforms.linux;
+  };
+})
