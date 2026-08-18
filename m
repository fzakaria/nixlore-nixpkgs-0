From: "LucasOe" <github@lucasoe.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] refern: init at 1.9.0
Date: Tue, 18 Aug 2026 22:13:19 +0000
Message-ID: <554086.patch.4b4922de2de9@nixpkgs.nixlore.dev>
In-Reply-To: <554086@nixpkgs.nixlore.dev>
References: <554086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554086/commits/4b4922de2de9ff267ec09161ff83233deff8290e
X-GitHub-Login: LucasOe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/refern/package.nix | 84 ++++++++++++++++++++++++++++++
 1 file changed, 84 insertions(+)
 create mode 100644 pkgs/by-name/re/refern/package.nix

diff --git a/pkgs/by-name/re/refern/package.nix b/pkgs/by-name/re/refern/package.nix
new file mode 100644
index 000000000000..75c9b58f5ce1
--- /dev/null
+++ b/pkgs/by-name/re/refern/package.nix
@@ -0,0 +1,84 @@
+{
+  lib,
+  stdenv,
+  rpmextract,
+  fetchurl,
+  autoPatchelfHook,
+  wrapGAppsHook3,
+  desktop-file-utils,
+  glib,
+  gtk3,
+  libayatana-appindicator,
+  libdrm,
+  libgbm,
+  libGL,
+  libheif,
+  libsoup_3,
+  wayland,
+  webkitgtk_4_1,
+  ...
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "refern";
+  version = "1.9.0";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchurl {
+    url = "https://storage.googleapis.com/refern-releases/releases/v${finalAttrs.version}/refern-${finalAttrs.version}-1.x86_64.rpm";
+    hash = "sha256-NQGISDUWSoft1x8iTbHKa60VKTH/3Ziy+SFqhedL6E8=";
+  };
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+    rpmextract
+    wrapGAppsHook3
+  ];
+
+  buildInputs = [
+    glib
+    gtk3
+    libayatana-appindicator
+    libdrm
+    libgbm
+    libGL
+    libheif
+    libsoup_3
+    wayland
+    webkitgtk_4_1
+  ];
+
+  preFixup = ''
+    gappsWrapperArgs+=(
+      --prefix PATH : "${lib.makeBinPath [ desktop-file-utils ]}"
+      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ libayatana-appindicator ]}"
+    )
+  '';
+
+  unpackPhase = ''
+    rpmextract "$src"
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p "$out"
+    mv usr/* "$out/"
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Visual reference manager";
+    homepage = "https://refern.app";
+    mainProgram = "refern";
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    license = lib.licenses.unfree;
+    platforms = [ "x86_64-linux" ];
+    maintainers = with lib.maintainers; [
+      lucasoe
+    ];
+  };
+})
