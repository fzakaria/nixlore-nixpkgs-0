From: "Josef Hofer" <josef.hofer@1und1.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] mist-cli: init at version 2.2
Date: Wed, 24 Sep 2025 10:51:40 +0000
Message-ID: <445764.patch.0204fa046217@nixpkgs.nixlore.dev>
In-Reply-To: <445764@nixpkgs.nixlore.dev>
References: <445764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445764/commits/0204fa04621703e91adc6dcf86497f16306ec72c
X-GitHub-Login: ojsef39
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/mist-cli/package.nix | 65 ++++++++++++++++++++++++++++
 1 file changed, 65 insertions(+)
 create mode 100644 pkgs/by-name/mi/mist-cli/package.nix

diff --git a/pkgs/by-name/mi/mist-cli/package.nix b/pkgs/by-name/mi/mist-cli/package.nix
new file mode 100644
index 000000000000..48b5bf6d5584
--- /dev/null
+++ b/pkgs/by-name/mi/mist-cli/package.nix
@@ -0,0 +1,65 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+  installShellFiles,
+  xar,
+  cpio,
+  nix-update-script,
+}:
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "mist-cli";
+  version = "2.2";
+
+  src = fetchurl {
+    url = "https://github.com/ninxsoft/mist-cli/releases/download/v${finalAttrs.version}/mist-cli.${finalAttrs.version}.pkg";
+    hash = "sha256-d+tm37X6JC5r23D8WTsxIkL0RU4U58pJmLermwjOgCE=";
+  };
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    installShellFiles
+    xar
+    cpio
+  ];
+
+  dontBuild = true;
+
+  unpackPhase = ''
+    runHook preUnpack
+
+    xar -xf "$src"
+    gunzip -dc Payload | cpio -idmv
+
+    runHook postUnpack
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    install -D usr/local/bin/mist "$out/bin/mist"
+
+    runHook postInstall
+  '';
+
+  postInstall = lib.optionalString (stdenvNoCC.buildPlatform.canExecute stdenvNoCC.hostPlatform) ''
+    installShellCompletion --cmd mist \
+      --bash <($out/bin/mist --generate-completion-script bash) \
+      --fish <($out/bin/mist --generate-completion-script fish) \
+      --zsh <($out/bin/mist --generate-completion-script zsh)
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Command-line tool that downloads macOS firmwares and installers";
+    homepage = "https://github.com/ninxsoft/mist-cli";
+    license = lib.licenses.mit;
+    mainProgram = "mist";
+    maintainers = with lib.maintainers; [ ojsef39 ];
+    platforms = lib.platforms.darwin;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+  };
+})
