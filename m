From: "yaaaarn" <30006414+yaaaarn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sysboard: init at 0-unstable-2025-11-23
Date: Wed, 27 May 2026 07:33:26 +0000
Message-ID: <524714.patch.c8e5c8781b2a@nixpkgs.nixlore.dev>
In-Reply-To: <524714@nixpkgs.nixlore.dev>
References: <524714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524714/commits/c8e5c8781b2a97ff312d58a224c84e36c8afe9b6
X-GitHub-Login: yaaaarn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sy/sysboard/package.nix | 78 ++++++++++++++++++++++++++++
 1 file changed, 78 insertions(+)
 create mode 100644 pkgs/by-name/sy/sysboard/package.nix

diff --git a/pkgs/by-name/sy/sysboard/package.nix b/pkgs/by-name/sy/sysboard/package.nix
new file mode 100644
index 000000000000..9376a72b7c50
--- /dev/null
+++ b/pkgs/by-name/sy/sysboard/package.nix
@@ -0,0 +1,78 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  glibmm,
+  gtk4-layer-shell,
+  gtkmm4,
+  wayland-scanner,
+  nix-update-script,
+  pkg-config,
+  wrapGAppsHook4,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "sysboard";
+  version = "0-unstable-2025-11-23";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "System64fumo";
+    repo = "sysboard";
+    rev = "1a032fb4dd76f3f5496955d293eab2ea90f7fc15";
+    hash = "sha256-wSx1YyzZvcuCscSSQi+nrvvIh0iFjLDQgnBXN80KfFU=";
+  };
+
+  postPatch = ''
+    substituteInPlace src/main.cpp \
+      --replace-fail /usr/share/sys64/board/config.conf $out/share/sys64/board/config.conf
+    substituteInPlace src/window.cpp \
+      --replace-fail /usr/share/sys64/board/style.css $out/share/sys64/board/style.css
+  '';
+
+  nativeBuildInputs = [
+    pkg-config
+    wrapGAppsHook4
+    wayland-scanner
+  ];
+
+  buildInputs = [
+    glibmm
+    gtk4-layer-shell
+    gtkmm4
+  ];
+
+  makeFlags = [
+    "DESTDIR=${placeholder "out"}"
+    "PREFIX="
+  ];
+
+  # populate version info used by `sysboard -v`:
+  configurePhase = ''
+    echo '#define GIT_COMMIT_MESSAGE "${finalAttrs.src.rev}"' >> src/git_info.hpp
+    echo '#define GIT_COMMIT_DATE "${lib.removePrefix "0-unstable-" finalAttrs.version}"' >> src/git_info.hpp
+  '';
+
+  # sysboard manually `dlopen`'s its library component
+  postInstall = ''
+    patchelf --add-rpath "$out/lib" "$out/bin/sysboard"
+  '';
+
+  strictDeps = true;
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version"
+      "branch"
+    ];
+  };
+
+  meta = {
+    description = "Simple virtual keyboard for wayland";
+    mainProgram = "sysboard";
+    homepage = "https://github.com/System64fumo/sysboard";
+    license = lib.licenses.wtfpl;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ yarn ];
+  };
+})
