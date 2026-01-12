From: "Atemu" <git@atemu.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xcursor-viewer: init at 0-unstable-2026-01-05
Date: Mon, 12 Jan 2026 13:15:36 +0000
Message-ID: <479341.patch.4487aa7d1f5e@nixpkgs.nixlore.dev>
In-Reply-To: <479341@nixpkgs.nixlore.dev>
References: <479341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479341/commits/4487aa7d1f5e1c73f61c16d3680f07a96789c117
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran this to preview a cursor theme on wayland and it worked as expected.

The updater also works.

(cherry picked from commit 71cddf59c06c3f2cdd2567c84a7ca2c03f3dba32)
---
 pkgs/by-name/xc/xcursor-viewer/package.nix | 38 ++++++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/xc/xcursor-viewer/package.nix

diff --git a/pkgs/by-name/xc/xcursor-viewer/package.nix b/pkgs/by-name/xc/xcursor-viewer/package.nix
new file mode 100644
index 000000000000..5f3c20580090
--- /dev/null
+++ b/pkgs/by-name/xc/xcursor-viewer/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  qt5,
+  unstableGitUpdater,
+}:
+
+stdenv.mkDerivation {
+  pname = "xcursor-viewer";
+  version = "0-unstable-2026-01-05";
+
+  src = fetchFromGitHub {
+    owner = "drizt";
+    repo = "xcursor-viewer";
+    rev = "216ed3b6b4694f75fc424862874dc5e2b66fb685";
+    hash = "sha256-faQuxHrUAqqSODDKZrRlMnWRj0NeM8hSHSbec7KSo50=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    qt5.wrapQtAppsHook
+  ];
+
+  buildInputs = [ qt5.qtbase ];
+
+  passthru.updateScript = unstableGitUpdater { };
+
+  meta = {
+    description = "A preview application for cursors in xcurosr format built in QT5";
+    homepage = "https://github.com/drizt/xcursor-viewer/";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ atemu ];
+    mainProgram = "xcursor-viewer";
+    platforms = lib.platforms.all;
+  };
+}
