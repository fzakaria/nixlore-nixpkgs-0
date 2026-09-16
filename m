From: "Matthew Brunelle" <ciferkey@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] trailer: init at 1.9.0
Date: Wed, 16 Sep 2026 19:35:32 +0000
Message-ID: <564003.patch.d16e3954cb9a@nixpkgs.nixlore.dev>
In-Reply-To: <564003@nixpkgs.nixlore.dev>
References: <564003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564003/commits/d16e3954cb9a04b5b1e80909f9cdb9bebd0169ff
X-GitHub-Login: ciferkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/trailer/package.nix | 74 +++++++++++++++++++++++++++++
 1 file changed, 74 insertions(+)
 create mode 100644 pkgs/by-name/tr/trailer/package.nix

diff --git a/pkgs/by-name/tr/trailer/package.nix b/pkgs/by-name/tr/trailer/package.nix
new file mode 100644
index 000000000000..26ee16aaa540
--- /dev/null
+++ b/pkgs/by-name/tr/trailer/package.nix
@@ -0,0 +1,74 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+  writeShellApplication,
+  cacert,
+  common-updater-scripts,
+  curl,
+  unzip,
+}:
+
+stdenvNoCC.mkDerivation {
+  pname = "trailer";
+  version = "1.9.0";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchurl {
+    name = "Trailer.zip";
+    url = "https://github.com/ptsochantaris/trailer/releases/download/v1.9.0/Trailer-1951.zip";
+    hash = "sha256-5pCLdKEihEehgopqVCIIHGfWfJ4JcIRIRx/UocTA6cc=";
+  };
+
+  dontPatch = true;
+  dontConfigure = true;
+  dontBuild = true;
+  dontFixup = true;
+
+  nativeBuildInputs = [ unzip ];
+
+  sourceRoot = "Trailer.app";
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p "$out/Applications/Trailer.app"
+    cp -R . "$out/Applications/Trailer.app"
+    mkdir -p "$out/bin"
+    ln -s "$out/Applications/Trailer.app/Contents/MacOS/Trailer" "$out/bin/trailer"
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = lib.getExe (writeShellApplication {
+    name = "trailer-update-script";
+    runtimeInputs = [
+      cacert
+      common-updater-scripts
+      curl
+    ];
+    text = ''
+      url=$(curl --fail --silent --show-error ''${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} \
+        "https://api.github.com/repos/ptsochantaris/trailer/releases/latest" \
+        | grep -o 'https://github\.com/ptsochantaris/trailer/releases/download/[^"]*\.zip' \
+        | head -n 1)
+      tag="''${url%/*}"
+      tag="''${tag##*/}"
+      version="''${tag#v}"
+
+      update-source-version trailer "$version" "" "$url"
+    '';
+  });
+
+  meta = {
+    description = "Manage GitHub pull requests and issues from the macOS menu bar";
+    homepage = "https://ptsochantaris.github.io/trailer/";
+    license = lib.licenses.mit;
+    mainProgram = "trailer";
+    maintainers = with lib.maintainers; [ ciferkey ];
+    platforms = lib.platforms.darwin;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+  };
+}
