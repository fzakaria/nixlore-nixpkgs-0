From: "Uzlkav" <177883133+Uzlkav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sysboard: init at 0-unstable-2025-10-23
Date: Tue, 31 Mar 2026 01:53:30 +0000
Message-ID: <505159.patch.6c44d79140d7@nixpkgs.nixlore.dev>
In-Reply-To: <505159@nixpkgs.nixlore.dev>
References: <505159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505159/commits/6c44d79140d7db341d997a4b336256ae100e1257
X-GitHub-Login: Uzlkav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Technically also 9.9.9 but upstream doesn't use tags
---
 pkgs/by-name/sy/sysboard/package.nix | 70 ++++++++++++++++++++++++++++
 1 file changed, 70 insertions(+)
 create mode 100644 pkgs/by-name/sy/sysboard/package.nix

diff --git a/pkgs/by-name/sy/sysboard/package.nix b/pkgs/by-name/sy/sysboard/package.nix
new file mode 100644
index 000000000000..162416504976
--- /dev/null
+++ b/pkgs/by-name/sy/sysboard/package.nix
@@ -0,0 +1,70 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  pkg-config,
+  makeWrapper,
+  wayland-scanner,
+  gtkmm4,
+  gtk4-layer-shell,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "sysboard";
+  version = "9.9.9-unstable-2025-10-23";
+
+  src = fetchFromGitHub {
+    owner = "System64fumo";
+    repo = "sysboard";
+    rev = "1a032fb4dd76f3f5496955d293eab2ea90f7fc15";
+    hash = "sha256-wSx1YyzZvcuCscSSQi+nrvvIh0iFjLDQgnBXN80KfFU=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  postPatch = ''
+    substituteInPlace src/main.cpp \
+      --replace-fail /usr/share/sys64/board/config.conf $out/share/sys64/board/config.conf
+    substituteInPlace src/window.cpp \
+      --replace-fail /usr/share/sys64/board/style.css $out/share/sys64/board/style.css
+  '';
+
+  makeFlags = [
+    "DESTDIR=${placeholder "out"}"
+    "PREFIX="
+  ];
+
+  nativeBuildInputs = [
+    pkg-config
+    wayland-scanner
+    makeWrapper
+  ];
+
+  buildInputs = [
+    gtkmm4
+    gtk4-layer-shell
+  ];
+
+  # populate version info used by `sysboard -v`:
+  postConfigure = ''
+    echo '#define GIT_COMMIT_MESSAGE "${finalAttrs.src.rev}\n"' >> src/git_info.hpp
+    echo '#define GIT_COMMIT_DATE "${lib.removePrefix "0-unstable-" finalAttrs.version}"' >> src/git_info.hpp
+  '';
+
+  # sysboard tries to manually `dlopen`'s its library component
+  postFixup = ''
+    wrapProgram $out/bin/sysboard --prefix LD_LIBRARY_PATH : $out/lib
+  '';
+
+  meta = {
+    description = "Simple virtual keyboard for wayland";
+    homepage = "https://github.com/System64fumo/sysboard";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [
+      uzlkav
+    ];
+    mainProgram = "sysboard";
+    platforms = lib.platforms.linux;
+  };
+})
