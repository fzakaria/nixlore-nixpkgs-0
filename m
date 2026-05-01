From: "kashw2" <supra4keanu@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flexbv: init at 5.3127
Date: Fri, 01 May 2026 08:31:37 +0000
Message-ID: <515342.patch.7613278d57d4@nixpkgs.nixlore.dev>
In-Reply-To: <515342@nixpkgs.nixlore.dev>
References: <515342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515342/commits/7613278d57d44a6057e51f9c0918c6850b2fb19b
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flexbv/package.nix | 62 ++++++++++++++++++++++++++++++
 1 file changed, 62 insertions(+)
 create mode 100644 pkgs/by-name/fl/flexbv/package.nix

diff --git a/pkgs/by-name/fl/flexbv/package.nix b/pkgs/by-name/fl/flexbv/package.nix
new file mode 100644
index 000000000000..dc94fac1653e
--- /dev/null
+++ b/pkgs/by-name/fl/flexbv/package.nix
@@ -0,0 +1,62 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  autoPatchelfHook,
+  dbus,
+  gtk3,
+  libdrm,
+  pango,
+  vulkan-loader,
+  libxtst,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "flexbv";
+  version = "5.3127";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchurl {
+    url = "https://pldaniels.com/flexbv5/releases/flexbv-std-${finalAttrs.version}-linux-x86_64.tar.gz";
+    hash = "sha256-22KMKkWpQ84LxsnrVYYahwPSbJk2zLFLEq4feRJWWWk=";
+  };
+
+  nativeBuildInputs = [ autoPatchelfHook ];
+
+  autoPatchelfIgnoreMissingDeps = [
+    "libsteam_api.so"
+    "libGLES_CM.so.1"
+    "libpdfium.so"
+  ];
+
+  buildInputs = [
+    dbus
+    gtk3
+    libdrm
+    pango
+    vulkan-loader
+    libxtst
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 flexbv $out/bin/flexbv
+    install -Dm755 fbvpdf5 $out/bin/fbvpdf5
+
+    runHook postInstall
+  '';
+
+  meta = {
+    homepage = "https://pldaniels.com/flexbv5/";
+    description = "Viewer for PCB layout boardview files";
+    changelog = "https://pldaniels.com/flexbv5/CHANGELOG.txt";
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    license = lib.licenses.unfree;
+    platforms = [ "x86_64-linux" ];
+    maintainers = with lib.maintainers; [ kashw2 ];
+    mainProgram = "flexbv";
+  };
+})
