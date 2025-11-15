From: "Maxim Moskalets" <Maxim.Moskalets@kaspersky.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kreya: init at 1.18.0
Date: Sat, 15 Nov 2025 22:26:21 +0000
Message-ID: <462064.patch.75830833efea@nixpkgs.nixlore.dev>
In-Reply-To: <462064@nixpkgs.nixlore.dev>
References: <462064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462064/commits/75830833efea869238413837f383bd301ddd93d2
X-GitHub-Login: maxmosk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kr/kreya/package.nix | 68 +++++++++++++++++++++++++++++++
 1 file changed, 68 insertions(+)
 create mode 100644 pkgs/by-name/kr/kreya/package.nix

diff --git a/pkgs/by-name/kr/kreya/package.nix b/pkgs/by-name/kr/kreya/package.nix
new file mode 100644
index 000000000000..14649b881009
--- /dev/null
+++ b/pkgs/by-name/kr/kreya/package.nix
@@ -0,0 +1,68 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  makeWrapper,
+  wrapGAppsHook4,
+  autoPatchelfHook,
+  btar,
+  icu,
+  gtk4,
+  webkitgtk_6_0,
+  openssl,
+}:
+
+let
+  libraries = [
+    icu
+    (lib.getLib stdenv.cc.cc)
+    gtk4
+    webkitgtk_6_0
+    openssl
+  ];
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "kreya";
+  version = "1.18.0";
+
+  src = fetchurl {
+    url = "https://stable-downloads.kreya.app/${finalAttrs.version}/Kreya-linux-x64.tar.gz";
+    hash = "sha256-oXDR1vwU0ikDq4eHFOXTlDgpODH6kVQu/2Ghed9c508=";
+  };
+
+  nativeBuildInputs = [
+    makeWrapper
+    autoPatchelfHook
+    wrapGAppsHook4
+  ];
+
+  buildInputs = libraries;
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 kreya -t $out/bin
+    install -Dm755 *.so -t $out/lib
+
+    mkdir -p $out/share/kreya/
+    cp -r example-project $out/share/kreya/
+    cp -r protoc $out/share/kreya/
+    cp kreya.xml $out/share/kreya/
+
+    wrapProgram $out/bin/kreya \
+      --set LD_LIBRARY_PATH "$out/lib:${lib.makeLibraryPath libraries}"
+
+    runHook postInstall
+  '';
+
+  dontStrip = true;
+
+  meta = {
+    description = "Kreya is a GUI client for gRPC and REST APIs";
+    homepage = "https://kreya.app/";
+    license = lib.licenses.unfree;
+    platforms = [ "x86_64-linux" ];
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+    maintainers = with lib.maintainers; [ maxmosk ];
+  };
+})
