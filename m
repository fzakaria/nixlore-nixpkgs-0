From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] the-dark-aid: init at 15
Date: Sat, 19 Jul 2025 18:43:54 +0000
Message-ID: <426727.patch.9133ae6ee04a@nixpkgs.nixlore.dev>
In-Reply-To: <426727@nixpkgs.nixlore.dev>
References: <426727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426727/commits/9133ae6ee04a1186768107b0a2d72d6725da2630
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/th/the-dark-aid/package.nix | 64 ++++++++++++++++++++++++
 1 file changed, 64 insertions(+)
 create mode 100644 pkgs/by-name/th/the-dark-aid/package.nix

diff --git a/pkgs/by-name/th/the-dark-aid/package.nix b/pkgs/by-name/th/the-dark-aid/package.nix
new file mode 100644
index 000000000000..e0122f0bc331
--- /dev/null
+++ b/pkgs/by-name/th/the-dark-aid/package.nix
@@ -0,0 +1,64 @@
+{
+  autoPatchelfHook,
+  lib,
+  makeWrapper,
+  pcre2,
+  qt5,
+  requireFile,
+  stdenv,
+}:
+let
+  qtVersion = lib.versions.majorMinor qt5.qtbase.version;
+in
+stdenv.mkDerivation rec {
+  name = "the-dark-aid";
+  version = "15";
+
+  src = requireFile rec {
+    name = "419450-thedarkaid_${version}_linux_qt${qtVersion}.tar.gz";
+    hash = "sha256-r+2GP3JcUM6DISGyCk+p8izxfwbZpL5nTpLwgwHMLuo=";
+
+    message = ''
+      Unfortunately, we cannot download file ${name} automatically, as it is not redistributable.
+      Please go to ${meta.downloadPage} to download it yourself, and add it to the Nix store
+      using
+
+        nix-prefetch-url --type sha256 file:///path/to/${name}
+
+      Then re-run the installation.
+    '';
+  };
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+    makeWrapper
+    qt5.wrapQtAppsHook
+  ];
+
+  propagatedBuildInputs = [
+    qt5.qtbase
+  ];
+
+  preferLocalBuild = true; # Because of having to manually download the sources
+
+  installPhase = ''
+    mkdir --parents "$out/opt/thedarkaid"
+    cp --recursive . "$out/opt/thedarkaid"
+  '';
+
+  postFixup = ''
+    makeWrapper "$out/opt/thedarkaid/thedarkaid" "$out/bin/thedarkaid" \
+      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath propagatedBuildInputs}:$out/opt/thedarkaid" \
+  '';
+
+  meta = {
+    description = "Character generator for The Dark Eye 5th Edition";
+    homepage = "https://www.ulisses-ebooks.de/product/309175";
+    downloadPage = "https://www.ulisses-ebooks.de/product/309175";
+    mainProgram = "thedarkaid";
+    license = lib.licenses.unfree;
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+    platforms = [ "x86_64-linux" ];
+    maintainers = with lib.maintainers; [ l0b0 ];
+  };
+}
