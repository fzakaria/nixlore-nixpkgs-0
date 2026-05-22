From: "Nikita Tikhonov" <nekit@nekit.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] happ: init at 2.15.0
Date: Fri, 22 May 2026 15:08:03 +0000
Message-ID: <523059.patch.3daca5801c19@nixpkgs.nixlore.dev>
In-Reply-To: <523059@nixpkgs.nixlore.dev>
References: <523059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523059/commits/3daca5801c1974f26eef327c41043d5bdc187074
X-GitHub-Login: nekitdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/happ/default.nix | 106 +++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix        |   2 +
 2 files changed, 108 insertions(+)
 create mode 100644 pkgs/tools/networking/happ/default.nix

diff --git a/pkgs/tools/networking/happ/default.nix b/pkgs/tools/networking/happ/default.nix
new file mode 100644
index 000000000000..5e1467bb3848
--- /dev/null
+++ b/pkgs/tools/networking/happ/default.nix
@@ -0,0 +1,106 @@
+{
+  autoPatchelfHook,
+  dpkg,
+  e2fsprogs,
+  fetchurl,
+  fontconfig,
+  freetype,
+  lib,
+  libGL,
+  libffi,
+  libgpg-error,
+  openssl,
+  qtbase,
+  stdenv,
+  wrapQtAppsHook,
+  zlib,
+}:
+
+let
+  deps = [
+    stdenv.cc.cc.lib
+    e2fsprogs
+    freetype
+    fontconfig
+    libffi
+    libGL
+    libgpg-error
+    qtbase
+    zlib
+    openssl
+  ];
+
+  version = "2.15.0";
+
+  hostSystem = stdenv.hostPlatform.system;
+
+  selectSystem = attrs: attrs.${hostSystem} or (throw "unsupported system: ${hostSystem}");
+
+  platform = selectSystem {
+    x86_64-linux = "x64";
+    aarch64-linux = "arm64";
+  };
+
+  hash = selectSystem {
+    x86_64-linux = "sha256-Xjo5LByAx2ME+RMqfshhFx6st5NehDdYrrZ/pksSOW4=";
+    aarch64-linux = "sha256-CETIXElIlGHEIitFp9dj0QE/u6/w4GNFK3NYEof+rL4=";
+  };
+
+  libraryPath = lib.makeLibraryPath [ openssl ];
+
+in
+
+stdenv.mkDerivation {
+  __structuredAttrs = true;
+
+  strictDeps = true;
+
+  pname = "happ";
+  inherit version;
+
+  src = fetchurl {
+    url = "https://github.com/Happ-proxy/happ-desktop/releases/download/${version}/Happ.linux.${platform}.deb";
+    inherit hash;
+  };
+
+  buildInputs = deps;
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+    wrapQtAppsHook
+    dpkg
+  ];
+
+  qtWrapperArgs = [
+    "--prefix LD_LIBRARY_PATH : ${libraryPath}"
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/share/happ $out/bin
+
+    mv usr/share/* $out/share
+    mv usr/bin/* $out/bin
+
+    mv opt/happ/* $out/share/happ
+
+    ln -s $out/share/happ/bin/Happ $out/bin
+    ln -s $out/share/happ/bin/happd $out/bin
+
+    sed -i "s|Exec.*$|Exec=$out/bin/Happ %f|" $out/share/applications/Happ.desktop
+
+    runHook postInstall
+  '';
+
+  meta = {
+    homepage = "https://happ.su/";
+    description = "Happ Proxy Utility";
+    changelog = "https://github.com/Happ-proxy/happ-desktop/releases/tag/${version}";
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    license = lib.licenses.unfree;
+    mainProgram = "Happ";
+    platforms = lib.platforms.linux;
+    maintainers = [ lib.maintainers.nekitdev ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b248a673f435..5c2c75642bd0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3311,6 +3311,8 @@ with pkgs;
 
   vpn-slice = python3Packages.callPackage ../tools/networking/vpn-slice { };
 
+  happ = qt6Packages.callPackage ../tools/networking/happ { };
+
   openconnectPackages = callPackage ../tools/networking/openconnect { };
 
   inherit (openconnectPackages) openconnect openconnect_openssl;
