From: "Bob van der Linden" <bobvanderlinden@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] silverbullet-cli: init at 2.6.1
Date: Sun, 19 Apr 2026 21:45:59 +0000
Message-ID: <511573.patch.b64926b19725@nixpkgs.nixlore.dev>
In-Reply-To: <511573@nixpkgs.nixlore.dev>
References: <511573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511573/commits/b64926b19725822de7804b32901b4f63c87cab59
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/silverbullet-cli/package.nix | 70 ++++++++++++++++++++
 1 file changed, 70 insertions(+)
 create mode 100644 pkgs/by-name/si/silverbullet-cli/package.nix

diff --git a/pkgs/by-name/si/silverbullet-cli/package.nix b/pkgs/by-name/si/silverbullet-cli/package.nix
new file mode 100644
index 000000000000..852933ebb185
--- /dev/null
+++ b/pkgs/by-name/si/silverbullet-cli/package.nix
@@ -0,0 +1,70 @@
+{
+  autoPatchelfHook,
+  common-updater-scripts,
+  fetchurl,
+  lib,
+  stdenv,
+  stdenvNoCC,
+  unzip,
+  writeShellScript,
+}:
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "silverbullet-cli";
+  version = "2.6.1";
+
+  src =
+    finalAttrs.passthru.sources.${stdenv.hostPlatform.system}
+      or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
+
+  dontUnpack = true;
+
+  nativeBuildInputs = lib.optionals stdenv.hostPlatform.isLinux [ autoPatchelfHook ] ++ [ unzip ];
+
+  buildInputs = [ stdenv.cc.cc.lib ];
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/bin
+    unzip -j $src silverbullet-cli -d $out/bin
+    chmod +x $out/bin/silverbullet-cli
+    runHook postInstall
+  '';
+
+  passthru = {
+    sources = {
+      "x86_64-linux" = fetchurl {
+        url = "https://github.com/silverbulletmd/silverbullet/releases/download/${finalAttrs.version}/silverbullet-cli-linux-x86_64.zip";
+        hash = "sha256-zE8phpI69COeuJ7yOG5jPo/Qp4TjxmyHD4rOsaIwCrI=";
+      };
+      "aarch64-linux" = fetchurl {
+        url = "https://github.com/silverbulletmd/silverbullet/releases/download/${finalAttrs.version}/silverbullet-cli-linux-aarch64.zip";
+        hash = "sha256-nrTjWWUUdeQSsPKHqoIYNkNAhmEjeqVWDWjMHyhQfPQ=";
+      };
+      "x86_64-darwin" = fetchurl {
+        url = "https://github.com/silverbulletmd/silverbullet/releases/download/${finalAttrs.version}/silverbullet-cli-darwin-x86_64.zip";
+        hash = "sha256-OuWd0Iw/WZ97GbexhDkUXb+wDM5x+SJ4iGRINXan4Jw=";
+      };
+      "aarch64-darwin" = fetchurl {
+        url = "https://github.com/silverbulletmd/silverbullet/releases/download/${finalAttrs.version}/silverbullet-cli-darwin-aarch64.zip";
+        hash = "sha256-7WMoHBfEVSFatLmKuEegSp02sAe4zt5csHrzDq/11ng=";
+      };
+    };
+
+    updateScript = writeShellScript "update-silverbullet-cli" ''
+      NEW_VERSION="$1"
+      for platform in ${lib.escapeShellArgs finalAttrs.meta.platforms}; do
+        ${lib.getExe' common-updater-scripts "update-source-version"} "silverbullet-cli" "$NEW_VERSION" --ignore-same-version --source-key="sources.$platform"
+      done
+    '';
+  };
+
+  meta = {
+    changelog = "https://github.com/silverbulletmd/silverbullet/blob/${finalAttrs.version}/website/CHANGELOG.md";
+    description = "CLI for driving a remote SilverBullet server";
+    homepage = "https://silverbullet.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ aorith ];
+    mainProgram = "silverbullet-cli";
+    platforms = builtins.attrNames finalAttrs.passthru.sources;
+  };
+})
