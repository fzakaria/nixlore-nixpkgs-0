From: "diffy" <hello@different-name.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spinshare: init at 3.32.1
Date: Wed, 22 Jul 2026 08:13:11 +0000
Message-ID: <544470.patch.2979dcc74d2c@nixpkgs.nixlore.dev>
In-Reply-To: <544470@nixpkgs.nixlore.dev>
References: <544470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544470/commits/2979dcc74d2ce0bf6dbf582af39fba72ea0fb18f
X-GitHub-Login: different-name
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spinshare/package.nix | 52 +++++++++++++++++++++++++++
 1 file changed, 52 insertions(+)
 create mode 100644 pkgs/by-name/sp/spinshare/package.nix

diff --git a/pkgs/by-name/sp/spinshare/package.nix b/pkgs/by-name/sp/spinshare/package.nix
new file mode 100644
index 000000000000..434b84c9348a
--- /dev/null
+++ b/pkgs/by-name/sp/spinshare/package.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  appimageTools,
+  fetchurl,
+  makeWrapper,
+}:
+
+let
+  pname = "spinshare";
+  version = "3.32.1";
+
+  src = fetchurl {
+    url = "https://github.com/SpinShare/client-next/releases/download/v${version}/SpinShare-${version}-x64.AppImage";
+    hash = "sha256-LJjMel0CsvBf+IgyH7DArj/1oWk/dKpPa1aIED69yeE=";
+  };
+
+  appimageContents = appimageTools.extract {
+    inherit pname version src;
+  };
+in
+(appimageTools.wrapType2 {
+  inherit pname version src;
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  extraInstallCommands = ''
+    install -Dm444 ${appimageContents}/SpinShare.desktop \
+      $out/share/applications/spinshare.desktop
+    substituteInPlace $out/share/applications/spinshare.desktop \
+      --replace-fail 'Exec=spinshare-client-next' 'Exec=spinshare'
+    install -Dm444 ${appimageContents}/usr/share/icons/hicolor/1024x1024/apps/SpinShare.png \
+      $out/share/icons/hicolor/1024x1024/apps/SpinShare.png
+
+    wrapProgram $out/bin/spinshare \
+      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}"
+  '';
+
+  meta = {
+    description = "Cross-platform custom chart client for Spin Rhythm XD";
+    homepage = "https://spinsha.re/client-next";
+    downloadPage = "https://github.com/SpinShare/client-next/releases";
+    changelog = "https://github.com/SpinShare/client-next/releases/tag/v${version}";
+    license = lib.licenses.agpl3Only;
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+    maintainers = with lib.maintainers; [ different-name ];
+    platforms = [ "x86_64-linux" ];
+    mainProgram = "spinshare";
+  };
+}).overrideAttrs
+  {
+    strictDeps = true;
+  }
