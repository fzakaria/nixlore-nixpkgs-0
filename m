From: "Ulysses Zhan" <UlyssesZhan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] fmodstudio: init at 2.03.12
Date: Sat, 21 Mar 2026 02:37:29 +0000
Message-ID: <501824.patch.b93135673709@nixpkgs.nixlore.dev>
In-Reply-To: <501824@nixpkgs.nixlore.dev>
References: <501824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501824/commits/b9313567370922c35d8387862075497b70d3a54a
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fm/fmodstudio/package.nix | 145 +++++++++++++++++++++++++
 pkgs/by-name/fm/fmodstudio/update.sh   |  50 +++++++++
 2 files changed, 195 insertions(+)
 create mode 100644 pkgs/by-name/fm/fmodstudio/package.nix
 create mode 100755 pkgs/by-name/fm/fmodstudio/update.sh

diff --git a/pkgs/by-name/fm/fmodstudio/package.nix b/pkgs/by-name/fm/fmodstudio/package.nix
new file mode 100644
index 000000000000..723eeb02e0b0
--- /dev/null
+++ b/pkgs/by-name/fm/fmodstudio/package.nix
@@ -0,0 +1,145 @@
+{
+  lib,
+  stdenvNoCC,
+  stdenv,
+  runCommand,
+  curl,
+  jq,
+  cacert,
+  dpkg,
+  _7zz,
+  autoPatchelfHook,
+  qt6,
+  icu56,
+  darwin,
+  withDoc ? false, # 14M
+  withExamples ? false, # 53M
+}:
+
+let
+  isLinux = stdenv.hostPlatform.isLinux;
+in
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "fmodstudio";
+  version = "2.03.12";
+
+  src =
+    runCommand "fmodstudio-download"
+      {
+        name = "fmodstudio${lib.replaceString "." "" finalAttrs.version}${
+          if isLinux then "linux64-installer.deb" else "mac-installer.dmg"
+        }";
+        nativeBuildInputs = [
+          curl
+          jq
+          cacert
+        ];
+        outputHashAlgo = "sha256";
+        outputHashMode = "flat";
+        outputHash =
+          if isLinux then
+            "sha256-jV1GqVqcvRMtK5zgnG4ENbpM3zGm106YfldoG4Ptq8c="
+          else
+            "sha256-3lUXnHn4qrZa84z6c6RNtD6Yo3oRHLrswBBkyLzSi2c=";
+        impureEnvVars = lib.fetchers.proxyImpureEnvVars ++ [
+          "NIX_FMOD_USERNAME"
+          "NIX_FMOD_PASSWORD"
+          "NIX_FMOD_USER"
+          "NIX_FMOD_TOKEN"
+        ];
+        upstreamPath = "files/fmodstudio/tool/${if isLinux then "Linux" else "Mac"}/";
+      }
+      ''
+        if [[ -z "$NIX_FMOD_TOKEN" ]] || [[ -z "$NIX_FMOD_USER" ]]; then
+          if [[ -z "$NIX_FMOD_USERNAME" ]] || [[ -z "$NIX_FMOD_PASSWORD" ]]; then
+            echo >&2
+            echo "***" >&2
+            echo "Cannot download FMOD Studio API due to lack of credentials. You may try either of the following options:" >&2
+            echo "1. Download ${finalAttrs.src.name} manually from ${finalAttrs.meta.downloadPage}" >&2
+            echo "   and add it to the Nix store by running `nix-store --add-fixed sha256 ${finalAttrs.src.name}`." >&2
+            echo "2. Put credentials in environment variables for the Nix builder process (nix-daemon in the multi-user case):" >&2
+            echo "   either set NIX_FMOD_TOKEN and NIX_FMOD_USER or set NIX_FMOD_USERNAME and NIX_FMOD_PASSWORD." >&2
+            echo "***" >&2
+            echo >&2
+            exit 1
+          fi
+
+          auth="$(curl -s -X POST -u "$NIX_FMOD_USERNAME:$NIX_FMOD_PASSWORD" "https://www.fmod.com/api-login" -d "{}")"
+          NIX_FMOD_TOKEN="$(echo "$auth" | jq -r .token)"
+          NIX_FMOD_USER="$(echo "$auth" | jq -r .user)"
+        fi
+
+        url="https://www.fmod.com/api-get-download-link?path=$upstreamPath&filename=${finalAttrs.src.name}&user_id=$NIX_FMOD_USER"
+        url="$(curl -s -H "Authorization: FMOD $NIX_FMOD_TOKEN" "$url" | jq -r .url)"
+        curl -L -o $out "$url"
+      '';
+
+  nativeBuildInputs =
+    if isLinux then
+      [
+        dpkg
+        autoPatchelfHook
+        qt6.wrapQtAppsHook
+      ]
+    else
+      [ _7zz ] ++ lib.optional (!withDoc || !withExamples) darwin.autoSignDarwinBinariesHook;
+
+  buildInputs = lib.optionals isLinux [
+    stdenv.cc.cc
+    icu56
+    qt6.qtbase
+    qt6.qtwebengine
+  ];
+
+  installPhase = ''
+    runHook preInstall
+  ''
+  + lib.optionalString isLinux ''
+    mkdir -p $out/{bin,opt/fmodstudio/lib}
+    ${lib.optionalString withDoc "cp -ar opt/fmodstudio/documentation $out/opt/fmodstudio"}
+    ${lib.optionalString withExamples "cp -ar opt/fmodstudio/examples $out/opt/fmodstudio"}
+    cp -ar opt/fmodstudio/{Plugins,Scripts,fmodstudio{,cl}} $out/opt/fmodstudio
+    cp -a opt/fmodstudio/lib/lib{fsbvorbis,opus,studio}.* $out/opt/fmodstudio/lib
+    cp -ar usr/* $out
+    ln -s $out/opt/fmodstudio/fmodstudio{,cl} -t $out/bin
+  ''
+  + lib.optionalString (!isLinux) ''
+    mkdir -p $out/{Applications,bin}
+    cp -ar "FMOD Studio.app" $out/Applications
+    ${lib.optionalString (
+      !withDoc
+    ) "rm -r \"$out/Applications/FMOD Studio.app/Contents/Resources/documentation\""}
+    ${lib.optionalString (
+      !withExamples
+    ) "rm -r \"$out/Applications/FMOD Studio.app/Contents/Resources/examples\""}
+    tee > $out/bin/fmodstudio <<EOF
+    #!/bin/sh
+    exec open -n "$out/Applications/FMOD Studio.app" --args "\$@"
+    EOF
+    chmod +x $out/bin/fmodstudio
+  ''
+  + ''
+    runHook postInstall
+  '';
+
+  preFixup = lib.optionalString isLinux ''
+    substituteInPlace $out/share/applications/fmodstudio.desktop \
+      --replace-fail Exec=/opt/fmodstudio/fmodstudio Exec=fmodstudio
+  '';
+
+  meta = {
+    description = "Desktop application for creation of adaptive audio";
+    homepage = "https://www.fmod.com";
+    downloadPage = "https://www.fmod.com/download#fmodstudio";
+    changelog = "https://www.fmod.com/docs/${finalAttrs.version}/studio/welcome-to-fmod-studio-revision-history.html";
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [ ulysseszhan ];
+    platforms = [
+      "x86_64-linux"
+      "x86_64-darwin"
+      "aarch64-darwin"
+    ];
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    mainProgram = "fmodstudio";
+  };
+})
diff --git a/pkgs/by-name/fm/fmodstudio/update.sh b/pkgs/by-name/fm/fmodstudio/update.sh
new file mode 100755
index 000000000000..5e3e9f1f4dd6
--- /dev/null
+++ b/pkgs/by-name/fm/fmodstudio/update.sh
@@ -0,0 +1,50 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl jq
+
+# Do not put this update script to fmodstudioapi.passthru.updateScript because it needs user input
+
+set -euo pipefail
+
+attr() {
+  nix-instantiate --eval -A fmodstudio.$1 ${2:+--system $2} --json | jq -r
+}
+
+read -p "Enter FMOD username/email: " username
+if [[ -z "$username" ]]; then
+  echo "Username/email cannot be empty"
+  exit 1
+fi
+read -s -p "Enter FMOD password: " password; echo
+if [[ -z "$password" ]]; then
+  echo "Password cannot be empty"
+  exit 1
+fi
+
+auth="$(curl -s -X POST -u "$username:$password" "https://www.fmod.com/api-login" -d "{}")"
+token=(-H "Authorization: FMOD $(echo "$auth" | jq -r .token)")
+user="$(echo "$auth" | jq -r .user)"
+if [[ "$user" == "null" ]]; then
+  echo "Login failed"
+  exit 1
+fi
+
+old_version=$(attr version)
+new_version=$(curl -s "https://www.fmod.com/api-downloads" "${token[@]}" \
+  | jq -r '.downloads.categories[] | select(.title == "FMOD Studio") | .products[0].versions | max_by(.version) | .version')
+if [[ "$new_version" == "$old_version" ]]; then
+  echo "Already up to date"
+  exit 0
+fi
+
+echo "Updating version: $old_version -> $new_version"
+nix_file=$(attr meta.position | cut -d : -f 1)
+sed -i "s/version = \"$old_version\";/version = \"$new_version\";/" "$nix_file"
+
+for system in x86_64-linux aarch64-darwin; do
+  old_hash=$(attr src.outputHash $system)
+  name=$(attr src.name $system)
+  url="$(curl -s "https://www.fmod.com/api-get-download-link?path=$(attr src.upstreamPath $system)&filename=$name&user_id=$user" "${token[@]}" | jq -r .url)"
+  new_hash=$(nix-hash --type sha256 --to-sri $(nix-prefetch-url "$url" --name $name))
+  echo "Updating hash: $old_hash -> $new_hash"
+  sed -i "s|\"$old_hash\"|\"$new_hash\"|" "$nix_file"
+done
