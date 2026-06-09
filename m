From: =?utf-8?q?Filip_Tron=C3=AD=C4=8Dek?= <filip@trnck.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ona-cli: init at 20260522.11804.0
Date: Tue, 09 Jun 2026 13:51:10 +0000
Message-ID: <529948.patch.576f1b4a257e@nixpkgs.nixlore.dev>
In-Reply-To: <529948@nixpkgs.nixlore.dev>
References: <529948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529948/commits/576f1b4a257e08ac1f23547c3fd4038bf759d939
X-GitHub-Login: filiptronicek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Ona Codex (GPT-5)

Co-authored-by: Codex <noreply@openai.com>
---
 maintainers/maintainer-list.nix     |  6 +++
 pkgs/by-name/on/ona-cli/package.nix | 70 +++++++++++++++++++++++++++++
 pkgs/by-name/on/ona-cli/update.sh   | 27 +++++++++++
 3 files changed, 103 insertions(+)
 create mode 100644 pkgs/by-name/on/ona-cli/package.nix
 create mode 100755 pkgs/by-name/on/ona-cli/update.sh

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index ae63778dcd31..98135b5fc4dd 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -9044,6 +9044,12 @@
     githubId = 40620903;
     name = "figsoda";
   };
+  filiptronicek = {
+    email = "filip@trnck.dev";
+    github = "filiptronicek";
+    githubId = 29888641;
+    name = "Filip Troníček";
+  };
   fin-w = {
     email = "fin-w@tutanota.com";
     github = "fin-w";
diff --git a/pkgs/by-name/on/ona-cli/package.nix b/pkgs/by-name/on/ona-cli/package.nix
new file mode 100644
index 000000000000..d22105924942
--- /dev/null
+++ b/pkgs/by-name/on/ona-cli/package.nix
@@ -0,0 +1,70 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+  versionCheckHook,
+}:
+
+let
+  stdenv = stdenvNoCC;
+
+  platform =
+    {
+      aarch64-darwin = "darwin-arm64";
+      aarch64-linux = "linux-arm64";
+      x86_64-darwin = "darwin-amd64";
+      x86_64-linux = "linux-amd64";
+    }
+    .${stdenv.hostPlatform.system};
+
+  hashes = {
+    aarch64-darwin = "sha256-qMmR5vD+qK61eb5zXZhl7taOUIS3i0wDm57m40cmZ0M=";
+    aarch64-linux = "sha256-45S7PM3X3Q8/IksfWwHPSwpqp9oFZFF2iFvPLAoDd2M=";
+    x86_64-darwin = "sha256-c0fWI6OeqBCqtyO4JAGiS9FyaZgkpOI6JjPgLzxKCPU=";
+    x86_64-linux = "sha256-Je5I5TA8I+mwGOvlGResP8u+DcZKz2LhxtZ6MAvv46k=";
+  };
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "ona-cli";
+  version = "20260522.11804.0";
+
+  src = fetchurl {
+    url = "https://releases.gitpod.io/cli/releases/${finalAttrs.version}/gitpod-${platform}";
+    hash = hashes.${stdenv.hostPlatform.system};
+  };
+
+  dontUnpack = true;
+  dontConfigure = true;
+  dontBuild = true;
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 ${finalAttrs.src} $out/bin/ona
+
+    runHook postInstall
+  '';
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "version";
+
+  passthru.updateScript = ./update.sh;
+
+  meta = {
+    description = "CLI for Ona development environments";
+    homepage = "https://ona.com";
+    license = lib.licenses.unfree;
+    mainProgram = "ona";
+    maintainers = [ lib.maintainers.filiptronicek ];
+    platforms = [
+      "aarch64-darwin"
+      "aarch64-linux"
+      "x86_64-darwin"
+      "x86_64-linux"
+    ];
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+  };
+})
diff --git a/pkgs/by-name/on/ona-cli/update.sh b/pkgs/by-name/on/ona-cli/update.sh
new file mode 100755
index 000000000000..641713b437bc
--- /dev/null
+++ b/pkgs/by-name/on/ona-cli/update.sh
@@ -0,0 +1,27 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p bash common-updater-scripts curl jq nix
+
+set -euo pipefail
+
+attr=ona-cli
+manifest_url="https://releases.gitpod.io/cli/stable/manifest.json"
+
+current_version=$(nix-instantiate --eval -E "with import ./. {}; ${attr}.version or (lib.getVersion ${attr})" | tr -d '"')
+latest_version=$(curl --fail --silent --show-error --location "$manifest_url" | jq --raw-output '.version')
+
+if [[ "$current_version" == "$latest_version" ]]; then
+    echo "package is up-to-date: $current_version"
+    exit 0
+fi
+
+update-source-version "$attr" "$latest_version" || true
+
+for system in \
+    aarch64-darwin \
+    aarch64-linux \
+    x86_64-darwin \
+    x86_64-linux; do
+    url=$(nix-instantiate --eval -E "with import ./. {}; ${attr}.src.url" --system "$system" | tr -d '"')
+    hash=$(nix --extra-experimental-features nix-command hash convert --to sri --hash-algo sha256 "$(nix-prefetch-url "$url")")
+    update-source-version "$attr" "$latest_version" "$hash" --system="$system" --ignore-same-version
+done
