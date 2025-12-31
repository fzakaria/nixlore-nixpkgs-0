From: "Kirk Sweeney" <kirk@cntd.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] proton-pass-cli: init at 1.3.2
Date: Wed, 31 Dec 2025 02:05:55 +0000
Message-ID: <475464.patch.6a835252f628@nixpkgs.nixlore.dev>
In-Reply-To: <475464@nixpkgs.nixlore.dev>
References: <475464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475464/commits/6a835252f62829509dd3b34f946aee9156f72134
X-GitHub-Login: kirksw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/proton-pass-cli/package.nix   | 78 +++++++++++++++++++
 pkgs/by-name/pr/proton-pass-cli/update.sh     |  7 ++
 pkgs/by-name/pr/proton-pass-cli/versions.json | 34 ++++++++
 3 files changed, 119 insertions(+)
 create mode 100644 pkgs/by-name/pr/proton-pass-cli/package.nix
 create mode 100644 pkgs/by-name/pr/proton-pass-cli/update.sh
 create mode 100644 pkgs/by-name/pr/proton-pass-cli/versions.json

diff --git a/pkgs/by-name/pr/proton-pass-cli/package.nix b/pkgs/by-name/pr/proton-pass-cli/package.nix
new file mode 100644
index 000000000000..2cef51fef12a
--- /dev/null
+++ b/pkgs/by-name/pr/proton-pass-cli/package.nix
@@ -0,0 +1,78 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  makeWrapper,
+  jq,
+  curl,
+  testers,
+}:
+
+let
+  versions = lib.importJSON ./versions.json;
+  arch =
+    if stdenv.hostPlatform.isx86_64 then
+      "x86_64"
+    else if stdenv.hostPlatform.isAarch64 then
+      "aarch64"
+    else
+      throw "Unsupported architecture";
+
+  os =
+    if stdenv.hostPlatform.isLinux then
+      "linux"
+    else if stdenv.hostPlatform.isDarwin then
+      "macos"
+    else
+      throw "Unsupported OS";
+  inherit (versions.passCliVersions.urls.${os}.${arch}) url hash;
+  inherit (versions.passCliVersions) version;
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "proton-pass-cli";
+  inherit version;
+
+  # run ./update
+  src = fetchurl {
+    inherit url;
+    sha256 = hash;
+  };
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  dontUnpack = true;
+  dontBuild = true;
+  dontConfigure = true;
+
+  installPhase = ''
+    mkdir -p $out/bin
+    cp $src $out/bin/pass-cli
+    chmod +x $out/bin/pass-cli
+
+    # add dependencies
+    wrapProgram $out/bin/pass-cli \
+      --prefix PATH : ${
+        lib.makeBinPath [
+          jq
+          curl
+        ]
+      }
+  '';
+
+  passthru = {
+    tests.version = testers.testVersion {
+      package = finalAttrs.finalPackage;
+      command = "pass-cli --version";
+    };
+    updateScript = ./update.sh;
+  };
+
+  meta = {
+    description = "Command-line interface for Proton Pass";
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+    license = lib.licenses.gpl3Only;
+    maintainers = [ lib.maintainers.kirksw ];
+    mainProgram = "pass-cli";
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+  };
+})
diff --git a/pkgs/by-name/pr/proton-pass-cli/update.sh b/pkgs/by-name/pr/proton-pass-cli/update.sh
new file mode 100644
index 000000000000..af298314abe6
--- /dev/null
+++ b/pkgs/by-name/pr/proton-pass-cli/update.sh
@@ -0,0 +1,7 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl
+# shellcheck shell=bash
+
+set -e
+
+curl https://proton.me/download/pass-cli/versions.json >versions.json
diff --git a/pkgs/by-name/pr/proton-pass-cli/versions.json b/pkgs/by-name/pr/proton-pass-cli/versions.json
new file mode 100644
index 000000000000..c8c6f044806d
--- /dev/null
+++ b/pkgs/by-name/pr/proton-pass-cli/versions.json
@@ -0,0 +1,34 @@
+{
+  "formatVersion": 1,
+  "passCliVersions": {
+    "version": "1.3.2",
+    "urls": {
+      "macos": {
+        "aarch64": {
+          "url": "https://proton.me/download/pass-cli/1.3.2/pass-cli-macos-aarch64",
+          "hash": "07e866c5a80fe4bb3e25cf0364df18f5fbddad3abe1e4308094ccc56c77c694e"
+        },
+        "x86_64": {
+          "url": "https://proton.me/download/pass-cli/1.3.2/pass-cli-macos-x86_64",
+          "hash": "5669132f21cd67ca7cc20bf31ce62242c6c34e3ccab23c860d285c4199401fb0"
+        }
+      },
+      "linux": {
+        "aarch64": {
+          "url": "https://proton.me/download/pass-cli/1.3.2/pass-cli-linux-aarch64",
+          "hash": "c399b06d8420a80534ed3e3ebd469891c569f17b4c14dca71935778c9423005c"
+        },
+        "x86_64": {
+          "url": "https://proton.me/download/pass-cli/1.3.2/pass-cli-linux-x86_64",
+          "hash": "5fb14ad6dd3e4ae046812b01ba16140a4711f0bb4240c8dba65a390752d2ba1d"
+        }
+      },
+      "windows": {
+        "x86_64": {
+          "url": "https://proton.me/download/pass-cli/1.3.2/pass-cli-windows-x86_64.zip",
+          "hash": "0b4d84f601d3c0ce20b1e4e5a4703c45a090cbb704b58d6c4d3309248109e977"
+        }
+      }
+    }
+  }
+}
