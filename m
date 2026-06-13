From: "Bobbe" <maxschlecht@web.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pipeasio: init at 1.0.0
Date: Sat, 13 Jun 2026 13:44:50 +0000
Message-ID: <531377.patch.caf3d70f8cca@nixpkgs.nixlore.dev>
In-Reply-To: <531377@nixpkgs.nixlore.dev>
References: <531377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531377/commits/caf3d70f8cca2c0114bc5fe649023d7b762d6262
X-GitHub-Login: 30350n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pipeasio/default.nix | 62 ++++++++++++++++++++++++++++
 1 file changed, 62 insertions(+)
 create mode 100644 pkgs/by-name/pi/pipeasio/default.nix

diff --git a/pkgs/by-name/pi/pipeasio/default.nix b/pkgs/by-name/pi/pipeasio/default.nix
new file mode 100644
index 000000000000..362d64b54fa9
--- /dev/null
+++ b/pkgs/by-name/pi/pipeasio/default.nix
@@ -0,0 +1,62 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  cmake,
+  pkg-config,
+  pipewire,
+  wine64Packages,
+  qt6,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "pipeasio";
+  version = "1.0.0";
+
+  src = fetchFromGitHub {
+    owner = "30350n";
+    repo = "pipeasio";
+    tag = "support-nixos";
+    hash = "sha256-uGyAGTxRIC0MTlOT9WnJ81mVssEm8T8ETaQsu00Qh7U=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    wine64Packages.stable
+    qt6.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    pipewire
+    qt6.qtbase
+  ];
+
+  cmakeFlags =
+    let
+      WINE_INCLUDE_DIRS = [
+        "${wine64Packages.stable}/include/wine"
+        "${wine64Packages.stable}/include/wine/windows"
+      ];
+    in
+    [ "-DWINE_INCLUDE_DIRS=${builtins.concatStringsSep ";" WINE_INCLUDE_DIRS}" ];
+
+  dontWrapQtApps = true;
+
+  postFixup = ''
+    wrapQtApp $out/bin/pipeasio-settings
+    wrapProgram $out/bin/pipeasio-register \
+        --set PIPEASIO_PREFIX "$out" \
+        --prefix PATH : "${wine64Packages.stable}/bin"
+  '';
+
+  meta = {
+    homepage = "https://m0n7y5.github.io/pipeasio/";
+    changelog = "https://github.com/M0n7y5/pipeasio/releases/tag/${finalAttrs.src.tag}";
+    description = "ASIO to Pipewire driver for WINE";
+    license = lib.licenses.gpl3;
+    maintainers = with lib.maintainers; [
+      _30350n
+    ];
+    platforms = [ "x86_64-linux" ];
+  };
+})
