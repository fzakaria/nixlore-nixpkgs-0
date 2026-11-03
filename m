From: "@mjones" <integ3rs@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] android-cli: init at 1.0.15433482 (#523302)
Date: Tue, 03 Nov 2026 00:14:37 +0000
Message-ID: <582484.patch.d6d8042eddab@nixpkgs.nixlore.dev>
In-Reply-To: <582484@nixpkgs.nixlore.dev>
References: <582484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582484/commits/d6d8042eddaba58422a1f72848f39cca3affa3ea
X-GitHub-Login: jonasfa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 46495d01ef96faf84abb1d350e69b8d48a15b70b)
---
 pkgs/by-name/an/android-cli/package.nix | 82 +++++++++++++++++++++++++
 1 file changed, 82 insertions(+)
 create mode 100644 pkgs/by-name/an/android-cli/package.nix

diff --git a/pkgs/by-name/an/android-cli/package.nix b/pkgs/by-name/an/android-cli/package.nix
new file mode 100644
index 000000000000..8960d28a5be5
--- /dev/null
+++ b/pkgs/by-name/an/android-cli/package.nix
@@ -0,0 +1,82 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  autoPatchelfHook,
+  writableTmpDirAsHomeHook,
+  versionCheckHook,
+}:
+
+let
+  platformData = {
+    x86_64-linux = {
+      url = "https://dl.google.com/android/cli/latest/linux_x86_64/android-cli";
+      hash = "sha256-1F9RVDPqiy60zs2CfWytKSPKeRC9KDTogw4Ml59HaeY=";
+    };
+    x86_64-darwin = {
+      url = "https://dl.google.com/android/cli/latest/darwin_x86_64/android-cli";
+      hash = "sha256-bXP9rRMSqQa3+kfUJnIeDb1LZXh2P2A6ytwunzjyfGs=";
+    };
+    aarch64-darwin = {
+      url = "https://dl.google.com/android/cli/latest/darwin_arm64/android-cli";
+      hash = "sha256-r47LXmilevW0td4N+SRTR7EFnCrPBdG7G/oTUAea90Q=";
+    };
+  };
+
+  systemData =
+    platformData.${stdenv.hostPlatform.system}
+      or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
+
+in
+stdenv.mkDerivation {
+  pname = "android-cli";
+  version = "1.0.15433482";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchurl {
+    name = "android-cli";
+    url = systemData.url;
+    hash = systemData.hash;
+  };
+
+  dontUnpack = true;
+
+  nativeBuildInputs = lib.optionals stdenv.hostPlatform.isLinux [
+    autoPatchelfHook
+  ];
+
+  dontConfigure = true;
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+    install -m755 -D $src $out/bin/android
+    runHook postInstall
+  '';
+
+  nativeInstallCheckInputs = [
+    writableTmpDirAsHomeHook
+    versionCheckHook
+  ];
+
+  doInstallCheck = true;
+
+  versionCheckKeepEnvironment = [ "HOME" ];
+
+  meta = with lib; {
+    description = "Android Command-Line Tool (CLI) by Google";
+    homepage = "https://developer.android.com/tools/agents/android-cli";
+    license = licenses.unfree;
+    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
+    maintainers = with maintainers; [ kirillrdy ];
+    teams = with teams; [ android ];
+    platforms = [
+      "x86_64-linux"
+      "x86_64-darwin"
+      "aarch64-darwin"
+    ];
+    mainProgram = "android";
+  };
+}
