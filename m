From: "hackeryarn" <artemchernyak@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mudita-center: init at 3.2.0
Date: Sat, 27 Sep 2025 18:33:31 +0000
Message-ID: <446727.patch.89fe37f31dc9@nixpkgs.nixlore.dev>
In-Reply-To: <446727@nixpkgs.nixlore.dev>
References: <446727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446727/commits/89fe37f31dc91525199b16f41ca2e86f35b706db
X-GitHub-Login: hackeryarn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mu/mudita-center/package.nix | 80 +++++++++++++++++++++++
 1 file changed, 80 insertions(+)
 create mode 100644 pkgs/by-name/mu/mudita-center/package.nix

diff --git a/pkgs/by-name/mu/mudita-center/package.nix b/pkgs/by-name/mu/mudita-center/package.nix
new file mode 100644
index 000000000000..aab925171be4
--- /dev/null
+++ b/pkgs/by-name/mu/mudita-center/package.nix
@@ -0,0 +1,80 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  undmg,
+  appimageTools,
+  makeWrapper,
+}:
+
+let
+
+  pname = "mudita-center";
+  version = "3.2.0";
+
+  src =
+    fetchurl
+      {
+        x86_64-darwin = {
+          url = "https://github.com/mudita/mudita-center/releases/download/${version}/Mudita-Center.dmg";
+          hash = "sha256-mVIEKDaMqIXfSN6lxF1uYfRXK2P3RJAW5j3Y/TT2KN4=";
+        };
+        x86_64-linux = {
+          url = "https://github.com/mudita/mudita-center/releases/download/${version}/Mudita-Center.AppImage";
+          hash = "sha256-8eRDtUgK6ATTaQ/o1IJNbB5X0gO0lUcDbRo+LQvTun0=";
+        };
+      }
+      .${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.system}");
+
+  meta = {
+    description = "Official updater for Mudita devices";
+    homepage = "https://mudita.com/products/software-apps/mudita-center/";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ hackeryarn ];
+    mainProgram = "mudita-center";
+    platforms = [
+      "x86_64-linux"
+      "x86_64-darwin"
+    ];
+  };
+  appimageContents = appimageTools.extract { inherit pname version src; };
+in
+if stdenv.hostPlatform.isDarwin then
+  stdenv.mkDerivation {
+    inherit
+      pname
+      version
+      src
+      meta
+      ;
+
+    sourceRoot = ".";
+    nativeBuildInputs = [ undmg ];
+
+    installPhase = ''
+      runHook preInstall
+      mkdir -p $out/Applications
+      cp -r *.app $out/Applications/
+      runHook postInstall
+    '';
+  }
+else
+  appimageTools.wrapType2 {
+    inherit
+      pname
+      version
+      src
+      meta
+      ;
+    nativeBuildInputs = [ makeWrapper ];
+    extraInstallCommands = ''
+      wrapProgram $out/bin/mudita-center \
+        --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations}}"
+      mkdir -p $out/share/{applications,mudita-center}
+      cp -a ${appimageContents}/{locales,resources} $out/share/mudita-center
+      cp -a ${appimageContents}/usr/share/icons $out/share
+      install -Dm 444 ${appimageContents}/mudita-center.desktop $out/share/applications
+      substituteInPlace $out/share/applications/mudita-center.desktop \
+      --replace-fail 'Exec=AppRun' 'Exec=mudita-center'
+    '';
+  }
