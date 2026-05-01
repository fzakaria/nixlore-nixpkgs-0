From: "chandler-barlow" <cbarlow@nvidia.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cmux: adding cmux to darwin packages
Date: Fri, 01 May 2026 17:06:15 +0000
Message-ID: <515543.patch.7807f654c1aa@nixpkgs.nixlore.dev>
In-Reply-To: <515543@nixpkgs.nixlore.dev>
References: <515543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515543/commits/7807f654c1aa15e4aad095309165ac238b20294f
X-GitHub-Login: chandler-barlow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../darwin/by-name/cm/cmux/package.nix        | 74 +++++++++++++++++++
 1 file changed, 74 insertions(+)
 create mode 100644 pkgs/os-specific/darwin/by-name/cm/cmux/package.nix

diff --git a/pkgs/os-specific/darwin/by-name/cm/cmux/package.nix b/pkgs/os-specific/darwin/by-name/cm/cmux/package.nix
new file mode 100644
index 000000000000..30278a8c2491
--- /dev/null
+++ b/pkgs/os-specific/darwin/by-name/cm/cmux/package.nix
@@ -0,0 +1,74 @@
+{
+  lib,
+  stdenvNoCC,
+  _7zz,
+  fetchurl,
+  nix-update-script,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "cmux";
+  version = "0.63.2";
+
+  src = fetchurl {
+    url = "https://github.com/manaflow-ai/cmux/releases/download/v${finalAttrs.version}/cmux-macos.dmg";
+    hash = "sha256-xk2KL1TzS7tCL6lA+8AdUlq8AUoJkpLIZtifIGI1qUw=";
+  };
+
+  sourceRoot = ".";
+
+  unpackPhase = ''
+    runHook preUnpack
+    7zz -snld x $src
+    runHook postUnpack
+  '';
+
+  nativeBuildInputs = [ _7zz ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/Applications $out/bin
+    mv cmux.app $out/Applications/
+    ln -s ../Applications/cmux.app/Contents/Resources/bin/cmux $out/bin/cmux
+
+    runHook postInstall
+  '';
+
+  resourceDir = "${placeholder "out"}/Applications/cmux.app/Contents/Resources";
+
+  postFixup = ''
+    mkdir -p $terminfo/share
+    cp -r $resourceDir/terminfo $terminfo/share/terminfo
+
+    cp -r $resourceDir/shell-integration $shell_integration
+  '';
+
+  outputs = [
+    "out"
+    "shell_integration"
+    "terminfo"
+  ];
+
+  passthru.updateScript = nix-update-script {
+    attrPath = "darwin.cmux";
+    extraArgs = [ "--use-github-releases" ];
+  };
+
+  meta = {
+    description = "Ghostty-based macOS terminal with vertical tabs and notifications for AI coding agents";
+    homepage = "https://www.cmux.dev/";
+    downloadPage = "https://github.com/manaflow-ai/cmux/releases";
+    changelog = "https://github.com/manaflow-ai/cmux/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ chandler-barlow ];
+    mainProgram = "cmux";
+    outputsToInstall = [
+      "out"
+      "shell_integration"
+      "terminfo"
+    ];
+    platforms = lib.platforms.darwin;
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+  };
+})
