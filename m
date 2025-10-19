From: "mrtnvgr" <martynovegorOF@yandex.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sforzando: init at 1.982~beta3
Date: Sun, 19 Oct 2025 07:08:32 +0000
Message-ID: <453450.patch.80384fd84053@nixpkgs.nixlore.dev>
In-Reply-To: <453450@nixpkgs.nixlore.dev>
References: <453450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453450/commits/80384fd84053b28c2c205f79914cf9a3512c0223
X-GitHub-Login: mrtnvgr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sf/sforzando/package.nix | 77 +++++++++++++++++++++++++++
 1 file changed, 77 insertions(+)
 create mode 100644 pkgs/by-name/sf/sforzando/package.nix

diff --git a/pkgs/by-name/sf/sforzando/package.nix b/pkgs/by-name/sf/sforzando/package.nix
new file mode 100644
index 000000000000..a31c942d6787
--- /dev/null
+++ b/pkgs/by-name/sf/sforzando/package.nix
@@ -0,0 +1,77 @@
+{
+  stdenvNoCC,
+  fetchzip,
+  dpkg,
+  autoPatchelfHook,
+  libx11,
+  libpulseaudio,
+  alsa-lib,
+  glibmm,
+  gtk3,
+  gtkmm3,
+  lib,
+
+  installStandalone ? true,
+}:
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "sforzando";
+  version = "1.982~beta3";
+
+  src = fetchzip {
+    url = "https://sforzando.s3.us-east-1.amazonaws.com/LINUX_plogue-sforzando_${finalAttrs.version}_x86_64.zip";
+    hash = "sha256-yTz+ZfBIi6jN2IZWYnk8AZsIRT2qc6lpaWKUfxaAJrs=";
+  };
+
+  nativeBuildInputs = [
+    dpkg
+    autoPatchelfHook
+  ];
+
+  buildInputs = [
+    libx11
+    libpulseaudio
+    alsa-lib
+    glibmm
+    gtk3.dev
+    gtkmm3
+  ];
+
+  unpackPhase = ''
+    runHook preUnpack
+    dpkg -x $src/plogue-sforzando_${finalAttrs.version}_amd64.deb ./
+    runHook postUnpack
+  '';
+
+  patchPhase = ''
+    runHook prePatch
+    sed -i "s+Exec=/opt/+Exec=$out/opt/+" usr/share/applications/plogue-sforzando.desktop
+    runHook postPatch
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out
+    cp -r usr/* $out/
+    cp -r opt $out/opt
+
+    ${lib.optionalString installStandalone ''
+      mkdir -p $out/bin
+      ln -s $out/opt/Plogue/sforzando/sforzando $out/bin/sforzando
+    ''}
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Free, highly SFZ 2.0 compliant sample player";
+    homepage = "https://www.plogue.com/products/sforzando.html";
+    license = lib.licenses.unfree;
+    sourceProvenance = [ lib.sourceTypes.binaryBytecode ];
+    platforms = lib.platforms.linux;
+    maintainers = [ lib.maintainers.mrtnvgr ];
+  }
+  // lib.optionalAttrs installStandalone {
+    mainProgram = "sforzando";
+  };
+})
