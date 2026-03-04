From: "uku" <hi@uku.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wl-tray-bridge: init at 0.1.0-unstable-2026-02-16
Date: Wed, 04 Mar 2026 14:06:46 +0000
Message-ID: <496570.patch.3a151be7e6a0@nixpkgs.nixlore.dev>
In-Reply-To: <496570@nixpkgs.nixlore.dev>
References: <496570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496570/commits/3a151be7e6a0144f266b9a88858fd215ce117516
X-GitHub-Login: uku3lig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wl/wl-tray-bridge/package.nix | 49 ++++++++++++++++++++++
 1 file changed, 49 insertions(+)
 create mode 100644 pkgs/by-name/wl/wl-tray-bridge/package.nix

diff --git a/pkgs/by-name/wl/wl-tray-bridge/package.nix b/pkgs/by-name/wl/wl-tray-bridge/package.nix
new file mode 100644
index 000000000000..e753bbee7f7d
--- /dev/null
+++ b/pkgs/by-name/wl/wl-tray-bridge/package.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  rustPlatform,
+  cairo,
+  fetchFromGitHub,
+  nix-update-script,
+  pango,
+  patchelf,
+  pkg-config,
+  wayland,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "wl-tray-bridge";
+  version = "0.1.0-unstable-2026-02-16";
+
+  src = fetchFromGitHub {
+    owner = "mahkoh";
+    repo = "wl-tray-bridge";
+    rev = "04cb349720f266917b5490e4a02f08d6ddf3f233";
+    hash = "sha256-pYmFEqMMEsSTYBwxbD2l2F+lO7WuVt1FFmnkCCoaXf0=";
+  };
+
+  cargoHash = "sha256-TM3Jsgmp5idFIOMm+qz0rNEWEhcGeQywF7ZmKlg6CXg=";
+
+  nativeBuildInputs = [
+    patchelf
+    pkg-config
+  ];
+
+  buildInputs = [
+    cairo
+    pango
+  ];
+
+  postFixup = ''
+    patchelf --add-rpath ${lib.makeLibraryPath [ wayland ]} $out/bin/wl-tray-bridge
+  '';
+
+  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
+
+  meta = {
+    description = "Bridges the gap between the StatusNotifierItem protocols and wayland compositors implementing jay-tray-v1";
+    homepage = "https://github.com/mahkoh/wl-tray-bridge";
+    license = lib.licenses.gpl3;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ uku3lig ];
+    mainProgram = "wl-tray-bridge";
+  };
+})
