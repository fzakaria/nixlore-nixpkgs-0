From: "mmfallacy" <31348500+mmfallacy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] omniwm: init at 0.6.3
Date: Sat, 15 Aug 2026 16:56:44 +0000
Message-ID: <553034.patch.622f9b32a385@nixpkgs.nixlore.dev>
In-Reply-To: <553034@nixpkgs.nixlore.dev>
References: <553034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553034/commits/622f9b32a385c0eaadcfbb8d8928bb85ae692b97
X-GitHub-Login: mmfallacy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/om/omniwm/package.nix | 59 ++++++++++++++++++++++++++++++
 1 file changed, 59 insertions(+)
 create mode 100644 pkgs/by-name/om/omniwm/package.nix

diff --git a/pkgs/by-name/om/omniwm/package.nix b/pkgs/by-name/om/omniwm/package.nix
new file mode 100644
index 000000000000..5051dff86ae6
--- /dev/null
+++ b/pkgs/by-name/om/omniwm/package.nix
@@ -0,0 +1,59 @@
+{
+  fetchurl,
+  libarchive,
+  lib,
+  stdenvNoCC,
+  nix-update-script,
+}:
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "omniwm";
+  version = "0.6.3";
+
+  src = fetchurl {
+    url = "https://github.com/BarutSRB/OmniWM/releases/download/v${finalAttrs.version}/OmniWM-v${finalAttrs.version}.zip";
+    hash = "sha256-rDRDQYOUxvntH5mA1EoXa6LPeqV2zN3OpnaD+eHOLiU=";
+  };
+
+  sourceRoot = "OmniWM.app";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  # Using bsdtar instead of unzip as unzip breaks .app codesigning.
+  # Unpack using bsdtar before installation instead.
+  unpackCmd = # bash
+    ''bsdtar -xf "$curSrc"'';
+
+  nativeBuildInputs = [ libarchive ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p "$out/Applications/OmniWM.app"
+    cp -r . "$out/Applications/OmniWM.app"
+
+    # Symlink executables to bin
+    mkdir -p "$out/bin"
+    ln -s "$out/Applications/OmniWM.app/Contents/MacOS/OmniWM" "$out/bin/OmniWM"
+    ln -s "$out/Applications/OmniWM.app/Contents/MacOS/omniwmctl" "$out/bin/omniwmctl"
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  # No version checks are possible as `omniwmctl version` expects a running OmniWM instance with IPC enabled.
+
+  meta = {
+    description = "MacOS Niri and Hyprland inspired tiling window manager";
+    homepage = "https://github.com/BarutSRB/OmniWM";
+    license = lib.licenses.gpl2Only;
+    mainProgram = "OmniWM";
+    platforms = [ "aarch64-darwin" ];
+    maintainers = with lib.maintainers; [
+      mmfallacy
+      samiser
+    ];
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+  };
+})
