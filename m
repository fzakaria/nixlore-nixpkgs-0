From: "Pavel Borzenkov" <pavel@borzenkov.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qman: init at 1.5.1
Date: Fri, 19 Jun 2026 15:30:15 +0000
Message-ID: <533327.patch.ec1fbd022c09@nixpkgs.nixlore.dev>
In-Reply-To: <533327@nixpkgs.nixlore.dev>
References: <533327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533327/commits/ec1fbd022c09abdc6c5e1ee89df040ade2c66a37
X-GitHub-Login: pborzenkov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/plp13/qman

Assisted-by: nix-init
---
 pkgs/by-name/qm/qman/package.nix | 78 ++++++++++++++++++++++++++++++++
 1 file changed, 78 insertions(+)
 create mode 100644 pkgs/by-name/qm/qman/package.nix

diff --git a/pkgs/by-name/qm/qman/package.nix b/pkgs/by-name/qm/qman/package.nix
new file mode 100644
index 000000000000..dc3c90618df1
--- /dev/null
+++ b/pkgs/by-name/qm/qman/package.nix
@@ -0,0 +1,78 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  runtimeShell,
+  man-db,
+  groff,
+  xdg-utils,
+  meson,
+  ninja,
+  pkg-config,
+  cmake,
+  python3Packages,
+  ncurses,
+  zlib,
+  bzip2,
+  xz,
+  cunit,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "qman";
+  version = "1.5.1";
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "plp13";
+    repo = "qman";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-z3ILbbwcCYZT8qabVaGnMCyZRag8djEI32i6G7cLL2A=";
+  };
+
+  postPatch = ''
+    substituteInPlace src/qman_tests_list.sh \
+      --replace-fail "/usr/bin/env bash" ${runtimeShell}
+    substituteInPlace src/config_def.py \
+      --replace-fail "/usr/bin/man" ${man-db}/bin/man \
+      --replace-fail "/usr/bin/groff" ${groff}/bin/groff \
+      --replace-fail "/usr/bin/whatis" ${man-db}/bin/whatis \
+      --replace-fail "/usr/bin/apropos" ${man-db}/bin/apropos \
+      --replace-fail "/usr/bin/xdg-open" ${xdg-utils}/bin/xdg-open \
+      --replace-fail "/usr/bin/xdg-email" ${xdg-utils}/bin/xdg-email
+  '';
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+    cmake
+    python3Packages.cogapp
+  ];
+
+  buildInputs = [
+    ncurses
+    zlib
+    bzip2
+    xz
+    cunit
+  ];
+
+  mesonFlags = [
+    "-Dconfigdir=${placeholder "out"}/etc/xdg/qman"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "A more modern man page viewer for our terminals";
+    homepage = "https://github.com/plp13/qman";
+    changelog = "https://github.com/plp13/qman/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.bsd2;
+    maintainers = with lib.maintainers; [ pborzenkov ];
+    mainProgram = "qman";
+    platforms = lib.platforms.all;
+  };
+})
