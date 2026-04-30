From: "gkaganov" <gkaganov@tuta.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] jmc: init at 9.1.2
Date: Thu, 30 Apr 2026 19:07:01 +0000
Message-ID: <515133.patch.723948638a89@nixpkgs.nixlore.dev>
In-Reply-To: <515133@nixpkgs.nixlore.dev>
References: <515133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515133/commits/723948638a892f7bc071d24e95269cdab4d434eb
X-GitHub-Login: gkaganov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jm/jmc/package.nix | 86 +++++++++++++++++++++++++++++++++
 1 file changed, 86 insertions(+)
 create mode 100644 pkgs/by-name/jm/jmc/package.nix

diff --git a/pkgs/by-name/jm/jmc/package.nix b/pkgs/by-name/jm/jmc/package.nix
new file mode 100644
index 000000000000..8ab011427f0e
--- /dev/null
+++ b/pkgs/by-name/jm/jmc/package.nix
@@ -0,0 +1,86 @@
+{
+  lib,
+  fetchurl,
+  autoPatchelfHook,
+  jdk21,
+  jdk ? jdk21,
+  makeWrapper,
+  stdenvNoCC,
+  glib,
+  gtk3,
+  webkitgtk_4_1,
+  gsettings-desktop-schemas,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "jmc";
+  version = "9.1.2";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchurl {
+    url = "https://download.java.net/java/GA/jmc9/05/binaries/jmc-${finalAttrs.version}_linux-x64.tar.gz";
+    hash = "sha256-nCUT8pMwtdjSovdvjlbzleD3+KTbxPZwFUkS/0doook=";
+  };
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+    makeWrapper
+  ];
+
+  buildInputs = [
+    gtk3
+    glib
+    webkitgtk_4_1
+    gsettings-desktop-schemas
+  ];
+
+  sourceRoot = "jmc-${finalAttrs.version}_linux-x64/JDK Mission Control";
+
+  postUnpack = ''
+    rm -rf "$sourceRoot"/plugins/com.sun.jna_*/com/sun/jna/{aix*,dragonflybsd*,freebsd*,openbsd*,sunos*,win32*}
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/libexec/jdk-mission-control
+    cp -r ./* $out/libexec/jdk-mission-control/
+
+    mkdir -p $out/bin
+    makeWrapper $out/libexec/jdk-mission-control/jmc $out/bin/jmc \
+      --set JAVA_HOME "${jdk}" \
+      --add-flags "-vm ${jdk}/bin" \
+      --prefix PATH : "${jdk}/bin" \
+      --prefix LD_LIBRARY_PATH : "${
+        lib.makeLibraryPath [
+          gtk3
+          glib
+          webkitgtk_4_1
+        ]
+      }" \
+      --prefix XDG_DATA_DIRS : "${gtk3}/share/gsettings-schemas/${gtk3.name}:${gsettings-desktop-schemas}/share/gsettings-schemas/${gsettings-desktop-schemas.name}"
+
+    runHook postInstall
+  '';
+
+  meta = {
+    homepage = "https://github.com/openjdk/jmc";
+    description = "Production time profiling and diagnostics tools suite for Java";
+    longDescription = ''
+      JDK Mission Control is an open source production time profiling and
+      diagnostics tool suite for Java.
+    '';
+    changelog = "https://www.oracle.com/java/technologies/javase/jmc9-release-notes.html";
+    sourceProvenance = with lib.sourceTypes; [
+      binaryBytecode
+      binaryNativeCode
+    ];
+    license = lib.licenses.upl;
+    mainProgram = "jmc";
+    maintainers = with lib.maintainers; [ gkaganov ];
+    teams = [ lib.teams.java ];
+    platforms = [ "x86_64-linux" ];
+  };
+})
