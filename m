From: "sophronesis" <oleksandr.buzynnyi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hyprquickframe: init at 1.1.0
Date: Thu, 12 Mar 2026 15:53:21 +0000
Message-ID: <499296.patch.01b6afa103ab@nixpkgs.nixlore.dev>
In-Reply-To: <499296@nixpkgs.nixlore.dev>
References: <499296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499296/commits/01b6afa103ab18c43082cbe9dee375f07852df0c
X-GitHub-Login: sophronesis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5)
---
 pkgs/by-name/hy/hyprquickframe/package.nix | 71 ++++++++++++++++++++++
 1 file changed, 71 insertions(+)
 create mode 100644 pkgs/by-name/hy/hyprquickframe/package.nix

diff --git a/pkgs/by-name/hy/hyprquickframe/package.nix b/pkgs/by-name/hy/hyprquickframe/package.nix
new file mode 100644
index 000000000000..f67b0a07af1b
--- /dev/null
+++ b/pkgs/by-name/hy/hyprquickframe/package.nix
@@ -0,0 +1,71 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  makeWrapper,
+  qt6,
+  quickshell,
+  grim,
+  imagemagick,
+  wl-clipboard,
+  libnotify,
+  satty,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "hyprquickframe";
+  version = "1.1.0";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "Ronin-CK";
+    repo = "HyprQuickFrame";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-hyu7ihDIVXfswghbY8I4kBkNqft5kZ7ARD9frethQx8=";
+  };
+
+  nativeBuildInputs = [
+    makeWrapper
+    qt6.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    qt6.qt5compat
+  ];
+
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/share/hyprquickframe
+    cp -r . $out/share/hyprquickframe/
+
+    mkdir -p $out/bin
+    makeWrapper ${quickshell}/bin/quickshell $out/bin/hyprquickframe \
+      --prefix PATH : ${
+        lib.makeBinPath [
+          quickshell
+          grim
+          imagemagick
+          wl-clipboard
+          libnotify
+          satty
+        ]
+      } \
+      --add-flags "-c $out/share/hyprquickframe -n"
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Quickshell-based screenshot utility for Hyprland";
+    homepage = "https://github.com/Ronin-CK/HyprQuickFrame";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.linux;
+    maintainers = [ lib.maintainers.sophronesis ];
+    mainProgram = "hyprquickframe";
+  };
+})
