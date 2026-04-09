From: "dichgrem" <brcefy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] husi: init at 1.1.1
Date: Thu, 09 Apr 2026 12:13:09 +0000
Message-ID: <508306.patch.c19cafc0b836@nixpkgs.nixlore.dev>
In-Reply-To: <508306@nixpkgs.nixlore.dev>
References: <508306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508306/commits/c19cafc0b83668446de683d8e148db41e974900b
X-GitHub-Login: Dichgrem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hu/husi/package.nix | 86 ++++++++++++++++++++++++++++++++
 1 file changed, 86 insertions(+)
 create mode 100644 pkgs/by-name/hu/husi/package.nix

diff --git a/pkgs/by-name/hu/husi/package.nix b/pkgs/by-name/hu/husi/package.nix
new file mode 100644
index 000000000000..0802458b6f3d
--- /dev/null
+++ b/pkgs/by-name/hu/husi/package.nix
@@ -0,0 +1,86 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  dpkg,
+  makeWrapper,
+  openjdk21,
+  libGL,
+  libX11,
+  fontconfig,
+  freetype,
+  libxext,
+  libxrender,
+  libxtst,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "husi";
+  version = "1.1.1";
+
+  src = fetchurl {
+    url = "https://codeberg.org/xchacha20-poly1305/husi/releases/download/v${finalAttrs.version}/fr.husi_${finalAttrs.version}_amd64.deb";
+    hash = "sha256-xdg1120vl2L2IuYs7zHHBZ8T2rrW9twcyOxw/bMv3Gc=";
+  };
+
+  nativeBuildInputs = [
+    dpkg
+    makeWrapper
+  ];
+
+  buildInputs = [
+    libGL
+    libX11
+    fontconfig
+    freetype
+    libxext
+    libxrender
+    libxtst
+  ];
+
+  dontConfigure = true;
+  dontBuild = true;
+
+  unpackPhase = ''
+    runHook preUnpack
+    dpkg-deb -x $src .
+    runHook postUnpack
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/libexec/husi
+    mkdir -p $out/bin
+
+    cp -r usr/lib/fr.husi/. $out/libexec/husi/
+    cp -r usr/share $out/
+
+    makeWrapper ${openjdk21}/bin/java $out/bin/husi \
+      --add-flags "-jar $out/libexec/husi/app/fr.husi.jar" \
+      --set JAVA_HOME ${openjdk21} \
+      --prefix LD_LIBRARY_PATH : ${
+        lib.makeLibraryPath [
+          libGL
+          libX11
+          fontconfig
+          freetype
+          libxext
+          libxrender
+          libxtst
+        ]
+      }
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Non-professional and recreational proxy tool integration";
+    homepage = "https://codeberg.org/xchacha20-poly1305/husi";
+    license = lib.licenses.gpl3Plus;
+    platforms = [ "x86_64-linux" ];
+    maintainers = with lib.maintainers; [ Dichgrem ];
+    mainProgram = "husi";
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+  };
+})
