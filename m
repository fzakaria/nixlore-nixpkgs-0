From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/32] ibmcloud-cli: move to pkgs/by-name
Date: Mon, 26 Jan 2026 01:47:07 +0000
Message-ID: <483842.patch.c7798cb4a924@nixpkgs.nixlore.dev>
In-Reply-To: <483842@nixpkgs.nixlore.dev>
References: <483842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483842/commits/c7798cb4a9243a75287b5b2da605469a2eeeae00
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/by-name/ib/ibmcloud-cli/package.nix  | 85 +++++++++++++++++++++++
 pkgs/by-name/ib/ibmcloud-cli/update.sh    | 29 ++++++++
 pkgs/tools/admin/ibmcloud-cli/default.nix | 84 ----------------------
 pkgs/tools/admin/ibmcloud-cli/update.sh   | 29 --------
 pkgs/top-level/all-packages.nix           |  2 -
 5 files changed, 114 insertions(+), 115 deletions(-)
 create mode 100644 pkgs/by-name/ib/ibmcloud-cli/package.nix
 create mode 100755 pkgs/by-name/ib/ibmcloud-cli/update.sh
 delete mode 100644 pkgs/tools/admin/ibmcloud-cli/default.nix
 delete mode 100755 pkgs/tools/admin/ibmcloud-cli/update.sh

diff --git a/pkgs/by-name/ib/ibmcloud-cli/package.nix b/pkgs/by-name/ib/ibmcloud-cli/package.nix
new file mode 100644
index 000000000000..1fea5163733b
--- /dev/null
+++ b/pkgs/by-name/ib/ibmcloud-cli/package.nix
@@ -0,0 +1,85 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+  installShellFiles,
+  writableTmpDirAsHomeHook,
+}:
+let
+  stdenv = stdenvNoCC;
+  arch =
+    with stdenv.hostPlatform;
+    if isx86_64 then
+      "amd64"
+    else if isAarch64 then
+      "arm64"
+    else if isi686 then
+      "386"
+    else if isPower64 && isLittleEndian then
+      "ppc64le"
+    else if isS390x then
+      "s390x"
+    else
+      throw "Unsupported arch: ${stdenv.hostPlatform.system}";
+  platform =
+    if stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64 then
+      "macos_arm64"
+    else if stdenv.hostPlatform.isDarwin then
+      "macos"
+    else
+      "linux_${arch}";
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "ibmcloud-cli";
+  version = "2.37.1";
+
+  src = fetchurl {
+    url = "https://download.clis.cloud.ibm.com/ibm-cloud-cli/${finalAttrs.version}/binaries/IBM_Cloud_CLI_${finalAttrs.version}_${platform}.tgz";
+    hash =
+      {
+        "x86_64-darwin" = "sha256-NqohbUj+FcReQr3ouq7QNdZOREk0nyCTug2bC4G2kOw=";
+        "aarch64-darwin" = "sha256-SYGela1vfxohcqPzk2DtqBNGaubHFoIgK14L/jwX0gc=";
+        "x86_64-linux" = "sha256-8W3QMLNcDDgb0V8j2HH0iNO+XqVHUsFw7Mmw7WCHsVY=";
+        "aarch64-linux" = "sha256-VtXLIPqDDovptQ83fjxQ4Ggk6WjTN18Z4hWwPuaY/dU=";
+        "i686-linux" = "sha256-qqlumSDuhD9G7dpVx9BCrA1wK96tqGvxDAvgtb4fW1o=";
+        "powerpc64le-linux" = "sha256-oyX2j55ywJdR4lOGSjfI/OcISGJXO7g2t1LI5/89y9w=";
+        "s390x-linux" = "sha256-XC8bMrDlR3dFFpMx/zjjMZz3d37jr9sNRWJEe56IqjE=";
+      }
+      .${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
+  };
+
+  nativeBuildInputs = [
+    installShellFiles
+    writableTmpDirAsHomeHook
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 ibmcloud $out/bin/ibmcloud
+    mkdir -p $out/share/ibmcloud
+    cp LICENSE NOTICE $out/share/ibmcloud
+    installShellCompletion --cmd ibmcloud --bash <($out/bin/ibmcloud --generate-bash-completion)
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = ./update.sh;
+
+  meta = {
+    description = "Command line client for IBM Cloud";
+    homepage = "https://cloud.ibm.com/docs/cli";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ emilytrau ];
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+      "i686-linux"
+      "powerpc64le-linux"
+      "s390x-linux"
+    ]
+    ++ lib.platforms.darwin;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    mainProgram = "ibmcloud";
+  };
+})
diff --git a/pkgs/by-name/ib/ibmcloud-cli/update.sh b/pkgs/by-name/ib/ibmcloud-cli/update.sh
new file mode 100755
index 000000000000..26f1525a3202
--- /dev/null
+++ b/pkgs/by-name/ib/ibmcloud-cli/update.sh
@@ -0,0 +1,29 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p bash nix-update common-updater-scripts nix jq
+
+set -euo pipefail
+
+currentVersion=$(nix-instantiate --eval -E "with import ./. {}; ibmcloud-cli.version or (lib.getVersion ibmcloud-cli)" | tr -d '"')
+latestVersion=$(curl ${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} -sL https://api.github.com/repos/IBM-Cloud/ibm-cloud-cli-release/releases/latest | jq --raw-output .tag_name | sed 's/^v//')
+
+if [[ "$currentVersion" == "$latestVersion" ]]; then
+    echo "package is up-to-date: $currentVersion"
+    exit 0
+fi
+
+update-source-version ibmcloud-cli $latestVersion || true
+
+for system in \
+    x86_64-linux \
+    aarch64-linux \
+    i686-linux \
+    powerpc64le-linux \
+    s390x-linux \
+    x86_64-darwin \
+    aarch64-darwin; do
+    tmp=$(mktemp -d)
+    curl -fsSL -o $tmp/ibmcloud-cli $(nix-instantiate --eval -E "with import ./. {}; ibmcloud-cli.src.url" --system "$system" | tr -d '"')
+    hash=$(nix --extra-experimental-features nix-command hash file $tmp/ibmcloud-cli)
+    update-source-version ibmcloud-cli $latestVersion $hash --system=$system --ignore-same-version
+    rm -rf $tmp
+done
diff --git a/pkgs/tools/admin/ibmcloud-cli/default.nix b/pkgs/tools/admin/ibmcloud-cli/default.nix
deleted file mode 100644
index 6527ce2cd014..000000000000
--- a/pkgs/tools/admin/ibmcloud-cli/default.nix
+++ /dev/null
@@ -1,84 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  installShellFiles,
-  writableTmpDirAsHomeHook,
-}:
-let
-  arch =
-    with stdenv.hostPlatform;
-    if isx86_64 then
-      "amd64"
-    else if isAarch64 then
-      "arm64"
-    else if isi686 then
-      "386"
-    else if isPower64 && isLittleEndian then
-      "ppc64le"
-    else if isS390x then
-      "s390x"
-    else
-      throw "Unsupported arch: ${stdenv.hostPlatform.system}";
-  platform =
-    if stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64 then
-      "macos_arm64"
-    else if stdenv.hostPlatform.isDarwin then
-      "macos"
-    else
-      "linux_${arch}";
-in
-stdenv.mkDerivation (finalAttrs: {
-  pname = "ibmcloud-cli";
-  version = "2.37.1";
-
-  src = fetchurl {
-    url = "https://download.clis.cloud.ibm.com/ibm-cloud-cli/${finalAttrs.version}/binaries/IBM_Cloud_CLI_${finalAttrs.version}_${platform}.tgz";
-    hash =
-      {
-        "x86_64-darwin" = "sha256-NqohbUj+FcReQr3ouq7QNdZOREk0nyCTug2bC4G2kOw=";
-        "aarch64-darwin" = "sha256-SYGela1vfxohcqPzk2DtqBNGaubHFoIgK14L/jwX0gc=";
-        "x86_64-linux" = "sha256-8W3QMLNcDDgb0V8j2HH0iNO+XqVHUsFw7Mmw7WCHsVY=";
-        "aarch64-linux" = "sha256-VtXLIPqDDovptQ83fjxQ4Ggk6WjTN18Z4hWwPuaY/dU=";
-        "i686-linux" = "sha256-qqlumSDuhD9G7dpVx9BCrA1wK96tqGvxDAvgtb4fW1o=";
-        "powerpc64le-linux" = "sha256-oyX2j55ywJdR4lOGSjfI/OcISGJXO7g2t1LI5/89y9w=";
-        "s390x-linux" = "sha256-XC8bMrDlR3dFFpMx/zjjMZz3d37jr9sNRWJEe56IqjE=";
-      }
-      .${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
-  };
-
-  nativeBuildInputs = [
-    installShellFiles
-    writableTmpDirAsHomeHook
-  ];
-
-  installPhase = ''
-    runHook preInstall
-
-    install -Dm755 ibmcloud $out/bin/ibmcloud
-    mkdir -p $out/share/ibmcloud
-    cp LICENSE NOTICE $out/share/ibmcloud
-    installShellCompletion --cmd ibmcloud --bash <($out/bin/ibmcloud --generate-bash-completion)
-
-    runHook postInstall
-  '';
-
-  passthru.updateScript = ./update.sh;
-
-  meta = {
-    description = "Command line client for IBM Cloud";
-    homepage = "https://cloud.ibm.com/docs/cli";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ emilytrau ];
-    platforms = [
-      "x86_64-linux"
-      "aarch64-linux"
-      "i686-linux"
-      "powerpc64le-linux"
-      "s390x-linux"
-    ]
-    ++ lib.platforms.darwin;
-    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-    mainProgram = "ibmcloud";
-  };
-})
diff --git a/pkgs/tools/admin/ibmcloud-cli/update.sh b/pkgs/tools/admin/ibmcloud-cli/update.sh
deleted file mode 100755
index 26f1525a3202..000000000000
--- a/pkgs/tools/admin/ibmcloud-cli/update.sh
+++ /dev/null
@@ -1,29 +0,0 @@
-#!/usr/bin/env nix-shell
-#!nix-shell -i bash -p bash nix-update common-updater-scripts nix jq
-
-set -euo pipefail
-
-currentVersion=$(nix-instantiate --eval -E "with import ./. {}; ibmcloud-cli.version or (lib.getVersion ibmcloud-cli)" | tr -d '"')
-latestVersion=$(curl ${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} -sL https://api.github.com/repos/IBM-Cloud/ibm-cloud-cli-release/releases/latest | jq --raw-output .tag_name | sed 's/^v//')
-
-if [[ "$currentVersion" == "$latestVersion" ]]; then
-    echo "package is up-to-date: $currentVersion"
-    exit 0
-fi
-
-update-source-version ibmcloud-cli $latestVersion || true
-
-for system in \
-    x86_64-linux \
-    aarch64-linux \
-    i686-linux \
-    powerpc64le-linux \
-    s390x-linux \
-    x86_64-darwin \
-    aarch64-darwin; do
-    tmp=$(mktemp -d)
-    curl -fsSL -o $tmp/ibmcloud-cli $(nix-instantiate --eval -E "with import ./. {}; ibmcloud-cli.src.url" --system "$system" | tr -d '"')
-    hash=$(nix --extra-experimental-features nix-command hash file $tmp/ibmcloud-cli)
-    update-source-version ibmcloud-cli $latestVersion $hash --system=$system --ignore-same-version
-    rm -rf $tmp
-done
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 44b34d531d40..6630a68cebcc 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12022,8 +12022,6 @@ with pkgs;
 
   freeciv_gtk = freeciv;
 
-  ibmcloud-cli = callPackage ../tools/admin/ibmcloud-cli { stdenv = stdenvNoCC; };
-
   # used as base package for iortcw forks
   iortcw_sp = callPackage ../by-name/io/iortcw/sp.nix { };
 
