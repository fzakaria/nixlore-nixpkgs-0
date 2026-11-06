From: "Joel Hooimeyer" <me@sgme.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dungeondraft: init at 1.2.0.1
Date: Fri, 06 Nov 2026 23:02:48 +0000
Message-ID: <584193.patch.49584eabde9b@nixpkgs.nixlore.dev>
In-Reply-To: <584193@nixpkgs.nixlore.dev>
References: <584193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584193/commits/49584eabde9b7124cfa70818902de107a85acd74
X-GitHub-Login: sgmedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/du/dungeondraft/package.nix | 93 ++++++++++++++++++++++++
 1 file changed, 93 insertions(+)
 create mode 100644 pkgs/by-name/du/dungeondraft/package.nix

diff --git a/pkgs/by-name/du/dungeondraft/package.nix b/pkgs/by-name/du/dungeondraft/package.nix
new file mode 100644
index 000000000000..993ca84f20fe
--- /dev/null
+++ b/pkgs/by-name/du/dungeondraft/package.nix
@@ -0,0 +1,93 @@
+{
+  alsa-lib,
+  dpkg,
+  lib,
+  libGL,
+  libkrb5,
+  libpulseaudio,
+  libx11,
+  libxcursor,
+  libxext,
+  libxi,
+  libxinerama,
+  libxrandr,
+  libxrender,
+  makeWrapper,
+  requireFile,
+  stdenv,
+  udev,
+  zenity,
+  zlib,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  pname = "dungeondraft";
+  version = "1.2.0.1";
+
+  src = requireFile {
+    name = "Dungeondraft-${finalAttrs.version}-Linux64.deb";
+    url = "https://dungeondraft.net/";
+    hash = "sha256-UvvUCQ1RkhwBPMet/zD0JjI7DPbF4ixzOX85Fi3v/BE=";
+  };
+
+  nativeBuildInputs = [
+    dpkg
+    makeWrapper
+  ];
+
+  buildInputs = [
+    alsa-lib
+    libGL
+    libkrb5
+    libpulseaudio
+    libx11
+    libxcursor
+    libxext
+    libxi
+    libxinerama
+    libxrandr
+    libxrender
+    udev
+    zlib
+  ];
+
+  dontConfigure = true;
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/{bin,share}
+    cp -R opt/Dungeondraft $out/share/dungeondraft
+    cp -R usr/share/. $out/share
+
+    makeWrapper $out/share/dungeondraft/Dungeondraft.x86_64 $out/bin/dungeondraft \
+      --prefix PATH : ${lib.makeBinPath [ zenity ]}
+
+    substituteInPlace $out/share/applications/Dungeondraft.desktop \
+      --replace-fail /opt/Dungeondraft/Dungeondraft.x86_64 $out/bin/dungeondraft \
+      --replace-fail /opt/Dungeondraft $out/share/dungeondraft
+
+    runHook postInstall
+  '';
+
+  # Setting the interpreter before the rpath causes a layout issue
+  postFixup = ''
+    patchelf --set-rpath ${lib.makeLibraryPath finalAttrs.buildInputs} $out/share/dungeondraft/Dungeondraft.x86_64
+    patchelf --set-interpreter ${stdenv.cc.bintools.dynamicLinker} $out/share/dungeondraft/Dungeondraft.x86_64
+    find $out/share/dungeondraft -name "*.so" -exec patchelf --set-rpath ${lib.makeLibraryPath finalAttrs.buildInputs} {} +
+  '';
+
+  meta = {
+    homepage = "https://dungeondraft.net/";
+    description = "Tabletop encounter map creation tool";
+    license = lib.licenses.unfree;
+    platforms = [ "x86_64-linux" ];
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    maintainers = with lib.maintainers; [ sgme ];
+    mainProgram = "dungeondraft";
+  };
+})
