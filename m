From: "0hlov3" <dev@schoenwald.aero>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] chainctl: init at 0.2.308
Date: Mon, 13 Jul 2026 08:50:17 +0000
Message-ID: <541357.patch.d26ebef41fa5@nixpkgs.nixlore.dev>
In-Reply-To: <541357@nixpkgs.nixlore.dev>
References: <541357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541357/commits/d26ebef41fa5a72b2538a0dda760b0f2c14e192b
X-GitHub-Login: 0hlov3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: 0hlov3 <dev@schoenwald.aero>
Assisted-by: OpenAI Codex, GPT-5.5
---
 pkgs/by-name/ch/chainctl/package.nix | 57 ++++++++++++++++++++++++++++
 pkgs/by-name/ch/chainctl/sources.nix | 25 ++++++++++++
 pkgs/by-name/ch/chainctl/update.sh   | 41 ++++++++++++++++++++
 3 files changed, 123 insertions(+)
 create mode 100644 pkgs/by-name/ch/chainctl/package.nix
 create mode 100644 pkgs/by-name/ch/chainctl/sources.nix
 create mode 100755 pkgs/by-name/ch/chainctl/update.sh

diff --git a/pkgs/by-name/ch/chainctl/package.nix b/pkgs/by-name/ch/chainctl/package.nix
new file mode 100644
index 000000000000..f5aaf3e80174
--- /dev/null
+++ b/pkgs/by-name/ch/chainctl/package.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+}:
+
+let
+  versionMetadata = import ./sources.nix;
+  source =
+    versionMetadata.sources.${stdenvNoCC.hostPlatform.system}
+      or (throw "Unsupported system: ${stdenvNoCC.hostPlatform.system}");
+in
+stdenvNoCC.mkDerivation {
+  pname = "chainctl";
+  version = versionMetadata.version;
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchurl {
+    inherit (source) url hash;
+  };
+
+  dontUnpack = true;
+  dontFixup = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 $src $out/bin/chainctl
+    ln -s chainctl $out/bin/docker-credential-cgr
+
+    runHook postInstall
+  '';
+
+  doInstallCheck = stdenvNoCC.buildPlatform.canExecute stdenvNoCC.hostPlatform;
+
+  installCheckPhase = ''
+    runHook preInstallCheck
+
+    $out/bin/chainctl version
+
+    runHook postInstallCheck
+  '';
+
+  passthru.updateScript = ./update.sh;
+
+  meta = {
+    description = "CLI for the Chainguard platform";
+    homepage = "https://edu.chainguard.dev/platform/chainctl/chainctl-docs/chainctl/";
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [ _0hlov3 ];
+    mainProgram = "chainctl";
+    platforms = lib.attrNames versionMetadata.sources;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+  };
+}
diff --git a/pkgs/by-name/ch/chainctl/sources.nix b/pkgs/by-name/ch/chainctl/sources.nix
new file mode 100644
index 000000000000..314f1476e330
--- /dev/null
+++ b/pkgs/by-name/ch/chainctl/sources.nix
@@ -0,0 +1,25 @@
+{
+  version = "0.2.308";
+
+  sources = {
+    aarch64-darwin = {
+      url = "https://dl.enforce.dev/chainctl/0.2.308/chainctl_darwin_arm64";
+      hash = "sha256-K21a1x9onBszjxt+8xqgfX+WkLAWIaHxKsIbxCzsGf0=";
+    };
+
+    x86_64-darwin = {
+      url = "https://dl.enforce.dev/chainctl/0.2.308/chainctl_darwin_x86_64";
+      hash = "sha256-UwAT2HmbAYahW3qXukO93bKFt2nB1Vb0cdXx0ysDnBQ=";
+    };
+
+    aarch64-linux = {
+      url = "https://dl.enforce.dev/chainctl/0.2.308/chainctl_linux_arm64";
+      hash = "sha256-9CLSq1yA25+lUx2dMZAiImASNwHKKBnV+ylE4846+U4=";
+    };
+
+    x86_64-linux = {
+      url = "https://dl.enforce.dev/chainctl/0.2.308/chainctl_linux_x86_64";
+      hash = "sha256-vsL3b8CED414jGSUOI2hUUfuuOpb4VuM9oOFcVez29E=";
+    };
+  };
+}
diff --git a/pkgs/by-name/ch/chainctl/update.sh b/pkgs/by-name/ch/chainctl/update.sh
new file mode 100755
index 000000000000..6d6127d02aa0
--- /dev/null
+++ b/pkgs/by-name/ch/chainctl/update.sh
@@ -0,0 +1,41 @@
+#! /usr/bin/env nix-shell
+#! nix-shell -i bash -p bash curl jq nix
+
+set -euo pipefail
+
+script_dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" &> /dev/null && pwd)"
+sources_file="${script_dir}/sources.nix"
+
+version="$(curl -fsSL "https://dl.enforce.dev/chainctl/latest/metadata.json" | jq -er '.version')"
+
+systems=(
+  "aarch64-darwin:darwin_arm64"
+  "x86_64-darwin:darwin_x86_64"
+  "aarch64-linux:linux_arm64"
+  "x86_64-linux:linux_x86_64"
+)
+
+{
+  printf '{\n'
+  printf '  version = "%s";\n\n' "${version}"
+  printf '  sources = {\n'
+
+  for system_platform in "${systems[@]}"; do
+    system="${system_platform%%:*}"
+    platform="${system_platform#*:}"
+    url="https://dl.enforce.dev/chainctl/${version}/chainctl_${platform}"
+    hash="$(nix store prefetch-file --json "${url}" | jq -r .hash)"
+
+    printf '    %s = {\n' "${system}"
+    printf '      url = "%s";\n' "${url}"
+    printf '      hash = "%s";\n' "${hash}"
+    printf '    };\n'
+
+    if [ "${system}" != "x86_64-linux" ]; then
+      printf '\n'
+    fi
+  done
+
+  printf '  };\n'
+  printf '}\n'
+} > "${sources_file}"
