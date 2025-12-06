From: "mrtnvgr" <martynovegorOF@yandex.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nils-k1v: init at 1.26
Date: Sat, 06 Dec 2025 15:25:22 +0000
Message-ID: <468448.patch.2d5684b1c647@nixpkgs.nixlore.dev>
In-Reply-To: <468448@nixpkgs.nixlore.dev>
References: <468448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468448/commits/2d5684b1c6477847c20fa0eecdeaaf1bf5fc6161
X-GitHub-Login: mrtnvgr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nils-k1v/package.nix | 60 ++++++++++++++++++++++++++++
 1 file changed, 60 insertions(+)
 create mode 100644 pkgs/by-name/ni/nils-k1v/package.nix

diff --git a/pkgs/by-name/ni/nils-k1v/package.nix b/pkgs/by-name/ni/nils-k1v/package.nix
new file mode 100644
index 000000000000..28aecb32ba98
--- /dev/null
+++ b/pkgs/by-name/ni/nils-k1v/package.nix
@@ -0,0 +1,60 @@
+{
+  stdenvNoCC,
+  lib,
+  fetchurl,
+  dpkg,
+  autoPatchelfHook,
+  SDL2,
+  cairo,
+  libxcb-util,
+  libxcb-cursor,
+
+  installVST3 ? true,
+  installVST2 ? true,
+}:
+stdenvNoCC.mkDerivation {
+  pname = "nils-k1v";
+  version = "1.26";
+
+  src = fetchurl {
+    url = "https://archive.org/download/nils-k1v-1.26/NilsK1v-x86_64.deb";
+    hash = "sha256-uRwUXRUK/MBaQSxF6ERKAsP/3m8W1gom6aqUFfqBV0o=";
+  };
+
+  nativeBuildInputs = [
+    dpkg
+    autoPatchelfHook
+  ];
+
+  buildInputs = [
+    SDL2
+    cairo
+    libxcb-util
+    libxcb-cursor
+  ];
+
+  installPhase = ''
+    dpkg -x $src .
+
+    pushd usr/local/lib/lxvst
+      ${lib.optionalString installVST3 ''
+        mkdir -p $out/lib/vst3
+        install -Dm755 libNilsK1vVST3.vst3 $out/lib/vst3/libNilsK1vVST3.so
+      ''}
+
+      ${lib.optionalString installVST2 ''
+        mkdir -p $out/lib/vst
+        install -Dm755 libNilsK1vVST2.so $out/lib/vst
+      ''}
+    popd
+  '';
+
+  meta = {
+    description = "Kawai K1 Emulation Plugin";
+    homepage = "https://www.nilsschneider.de/wp/nils-k1v";
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+    platforms = [ "x86_64-linux" ];
+    license = lib.licenses.unfree;
+    maintainers = [ lib.maintainers.mrtnvgr ];
+  };
+}
