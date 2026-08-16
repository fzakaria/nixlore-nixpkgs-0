From: "Yechiel Worenklein" <41305372+yechielw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] omasnap: init at 1.12.0
Date: Sun, 16 Aug 2026 10:37:16 +0000
Message-ID: <553279.patch.c6a32c930a87@nixpkgs.nixlore.dev>
In-Reply-To: <553279@nixpkgs.nixlore.dev>
References: <553279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553279/commits/c6a32c930a87bc5a6ce8852f4edf6f231cde5ba5
X-GitHub-Login: yechielw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/om/omasnap/package.nix | 88 +++++++++++++++++++++++++++++
 1 file changed, 88 insertions(+)
 create mode 100644 pkgs/by-name/om/omasnap/package.nix

diff --git a/pkgs/by-name/om/omasnap/package.nix b/pkgs/by-name/om/omasnap/package.nix
new file mode 100644
index 000000000000..41d392cb56ba
--- /dev/null
+++ b/pkgs/by-name/om/omasnap/package.nix
@@ -0,0 +1,88 @@
+{
+  lib,
+  stdenv,
+  bash,
+  cmake,
+  coreutils,
+  fetchFromGitHub,
+  grim,
+  hyprland,
+  kdePackages,
+  ninja,
+  pkg-config,
+  tesseract,
+  wayland,
+  wayland-protocols,
+  wl-clipboard,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "omasnap";
+  version = "1.12.0";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "tobi";
+    repo = "omasnap";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-5xmgIOFzvStMRpzgMy8fBdm34UVrCATYT+s+ZAR/odc=";
+  };
+
+  postPatch = ''
+    substituteInPlace CMakeLists.txt \
+      --replace-fail "/usr/share/wayland-protocols" \
+        "${wayland-protocols}/share/wayland-protocols"
+    substituteInPlace transform-smoke.cpp \
+      --replace-fail "/usr/bin/env bash" "${coreutils}/bin/env bash"
+  '';
+
+  nativeBuildInputs = [
+    cmake
+    kdePackages.wrapQtAppsHook
+    ninja
+    pkg-config
+    wayland
+  ];
+
+  buildInputs = [
+    kdePackages.layer-shell-qt
+    kdePackages.qtbase
+    wayland
+  ];
+
+  nativeCheckInputs = [
+    bash
+    coreutils
+    tesseract
+  ];
+
+  doCheck = true;
+  checkPhase = ''
+    runHook preCheck
+    QT_QPA_PLATFORM=offscreen ./omasnap-smoke "$TMPDIR/omasnap-smoke"
+    runHook postCheck
+  '';
+
+  qtWrapperArgs = [
+    "--prefix"
+    "PATH"
+    ":"
+    (lib.makeBinPath [
+      grim
+      hyprland
+      tesseract
+      wl-clipboard
+    ])
+  ];
+
+  meta = {
+    description = "Fast native Wayland screenshot and annotation overlay for Hyprland";
+    homepage = "https://github.com/tobi/omasnap";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ yechielw ];
+    mainProgram = "omasnap";
+    platforms = lib.platforms.linux;
+  };
+})
