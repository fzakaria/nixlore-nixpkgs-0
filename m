From: "kaynetik" <aleksandar@nesovic.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gatherv1: init at 1.35.1
Date: Wed, 25 Mar 2026 08:14:30 +0000
Message-ID: <503285.patch.43441eb86153@nixpkgs.nixlore.dev>
In-Reply-To: <503285@nixpkgs.nixlore.dev>
References: <503285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503285/commits/43441eb8615324c6289aa96a2c943067c790934c
X-GitHub-Login: kaynetik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: kaynetik <aleksandar@nesovic.dev>
---
 pkgs/by-name/ga/gatherv1/package.nix | 72 ++++++++++++++++++++++++++++
 1 file changed, 72 insertions(+)
 create mode 100644 pkgs/by-name/ga/gatherv1/package.nix

diff --git a/pkgs/by-name/ga/gatherv1/package.nix b/pkgs/by-name/ga/gatherv1/package.nix
new file mode 100644
index 000000000000..d0b7eb8d35a7
--- /dev/null
+++ b/pkgs/by-name/ga/gatherv1/package.nix
@@ -0,0 +1,72 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+  _7zz,
+  writeShellApplication,
+  curl,
+  common-updater-scripts,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "gatherv1";
+  version = "1.35.1";
+
+  src = fetchurl {
+    url = "https://downloads.gather.town/desktop/Gather-${finalAttrs.version}-universal.dmg";
+    hash = "sha256-3EPNd+UmafpVlNSeejqTXdvv3WsezZHF6upfs9ji2no=";
+  };
+
+  dontBuild = true;
+  dontFixup = true;
+
+  nativeBuildInputs = [ _7zz ];
+
+  sourceRoot = "Gather.app";
+
+  unpackPhase = ''
+    runHook preUnpack
+    7zz x -sns- "$src"
+    runHook postUnpack
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p "$out/Applications/Gather.app"
+    cp -R . "$out/Applications/Gather.app"
+    mkdir -p "$out/bin"
+    ln -s "$out/Applications/Gather.app/Contents/MacOS/Gather" "$out/bin/gatherv1"
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = lib.getExe (writeShellApplication {
+    name = "gatherv1-update-script";
+    runtimeInputs = [
+      curl
+      common-updater-scripts
+    ];
+    text = ''
+      version=$(
+        curl -sI https://api.v2.gather.town/api/v2/releases/latest/macos/v1 \
+          | grep -i '^location:' \
+          | grep -oE '[0-9]+\.[0-9]+\.[0-9]+'
+      )
+      update-source-version gatherv1 "$version" --file=./pkgs/by-name/ga/gatherv1/package.nix
+    '';
+  });
+
+  meta = {
+    description = "Virtual office and event space for remote collaboration (legacy v1 client)";
+    homepage = "https://www.gather.town";
+    license = lib.licenses.unfree;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    maintainers = with lib.maintainers; [ kaynetik ];
+    platforms = [
+      "aarch64-darwin"
+      "x86_64-darwin"
+    ];
+    mainProgram = "gatherv1";
+  };
+})
