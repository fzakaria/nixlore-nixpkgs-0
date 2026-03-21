From: "Ulysses Zhan" <UlyssesZhan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] fmodstudioapi: init at 2.03.12
Date: Sat, 21 Mar 2026 02:37:30 +0000
Message-ID: <501824.patch.a2653a987d25@nixpkgs.nixlore.dev>
In-Reply-To: <501824@nixpkgs.nixlore.dev>
References: <501824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501824/commits/a2653a987d25024e363f02fdae0ef75a406da5c3
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fm/fmodstudioapi/package.nix | 222 ++++++++++++++++++++++
 pkgs/by-name/fm/fmodstudioapi/update.sh   |  50 +++++
 2 files changed, 272 insertions(+)
 create mode 100644 pkgs/by-name/fm/fmodstudioapi/package.nix
 create mode 100755 pkgs/by-name/fm/fmodstudioapi/update.sh

diff --git a/pkgs/by-name/fm/fmodstudioapi/package.nix b/pkgs/by-name/fm/fmodstudioapi/package.nix
new file mode 100644
index 000000000000..5d16f1f72d31
--- /dev/null
+++ b/pkgs/by-name/fm/fmodstudioapi/package.nix
@@ -0,0 +1,222 @@
+{
+  lib,
+  stdenv,
+  stdenvNoCC,
+  runCommand,
+  versionCheckHook,
+  copyDesktopItems,
+  makeDesktopItem,
+  cacert,
+  jq,
+  _7zz,
+  autoPatchelfHook,
+  curl,
+  qt6,
+  icu56,
+  withFsbank ? withFsbankTool,
+  withStudio ? true,
+  withFsbankTool ? false,
+  withFmodProfiler ? false,
+  withResonanceAudio ? false,
+  withFmodHaptics ? false,
+  withDoc ? false,
+}:
+
+let
+  isLinux = stdenv.hostPlatform.isLinux;
+in
+
+assert
+  !isLinux
+  || stdenv.hostPlatform.isx86_64
+  || !withFsbankTool && !withFmodProfiler && !withResonanceAudio;
+assert !isLinux || withFsbank || !withFsbankTool;
+assert !isLinux || stdenv.hostPlatform.isx86 || !withFsbank;
+assert isLinux || !withFmodHaptics;
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "fmodstudioapi";
+  version = "2.03.12";
+
+  src =
+    runCommand "fmodstudioapi-download"
+      {
+        name = "fmodstudioapi${lib.replaceString "." "" finalAttrs.version}${
+          if isLinux then "linux.tar.gz" else "mac-installer.dmg"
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
+            "sha256-Wz5LJnXRZN7GaFwTT9tbyZiRkgyJr93C1LdFyFH5THI="
+          else
+            "sha256-uHDXO8WCLpYpvOX9Y495QidbTvquW4+EjyMb5YMumYs=";
+        impureEnvVars = lib.fetchers.proxyImpureEnvVars ++ [
+          "NIX_FMOD_USERNAME"
+          "NIX_FMOD_PASSWORD"
+          "NIX_FMOD_USER"
+          "NIX_FMOD_TOKEN"
+        ];
+        upstreamPath = "files/fmodstudio/api/${if isLinux then "Linux" else "Mac"}/";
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
+      [ autoPatchelfHook ] ++ lib.optionals (withFsbankTool || withFmodProfiler) [ qt6.wrapQtAppsHook ]
+    else
+      [ _7zz ];
+
+  buildInputs = lib.optionals isLinux (
+    [ stdenv.cc.cc ]
+    ++ lib.optionals (withFsbankTool || withFmodProfiler) [
+      icu56
+      qt6.qtbase
+    ]
+  );
+
+  installPhase =
+    let
+      libPath =
+        if isLinux then
+          {
+            i386 = "x86/";
+            x86_64 = "x86_64/";
+            arm = "arm/";
+            arm64 = "arm64/";
+          }
+          .${stdenvNoCC.hostPlatform.linuxArch}
+        else
+          "";
+    in
+    ''
+      runHook preInstall
+
+      install -Dm644 doc/LICENSE.TXT -t $out/share/licenses/fmodstudioapi
+      mkdir -p $out/{include,lib}
+      cp -a api/core/lib/${libPath}* $out/lib
+      cp -a api/core/inc/* $out/include
+    ''
+    + lib.optionalString withStudio ''
+      cp -a api/studio/lib/${libPath}* $out/lib
+      cp -a api/studio/inc/* $out/include
+    ''
+    + lib.optionalString withFsbank ''
+      cp -a api/fsbank/lib/${libPath}* $out/lib
+      cp -a api/fsbank/inc/* $out/include
+    ''
+    + lib.optionalString withDoc ''
+      mkdir -p $out/share/doc
+      cp -r "doc/FMOD API User Manual" $out/share/doc
+    ''
+    + lib.optionalString (isLinux && withFsbankTool) ''
+      install -Dm755 bin/fsbank{,_gui} -t $out/bin
+    ''
+    + lib.optionalString (!isLinux && withFsbankTool) ''
+      mkdir -p $out/{Applications,bin}
+      cp -r "tools/FSBank.app" $out/Applications
+      tee > $out/bin/fsbank_gui <<EOF
+      #!/bin/sh
+      exec open -n "$out/Applications/FSBank.app" --args "\$@"
+      EOF
+      chmod +x $out/bin/fsbank_gui
+    ''
+    + lib.optionalString (isLinux && withFmodProfiler) ''
+      install -Dm755 bin/fmodprofiler -t $out/bin
+    ''
+    + lib.optionalString (!isLinux && withFmodProfiler) ''
+      mkdir -p $out/{Applications,bin}
+      cp -r "tools/FMOD Profiler.app" $out/Applications
+      tee > $out/bin/fmodprofiler <<EOF
+      #!/bin/sh
+      exec open -n "$out/Applications/FMOD Profiler.app" --args "\$@"
+      EOF
+      chmod +x $out/bin/fmodprofiler
+    ''
+    + lib.optionalString withResonanceAudio ''
+      cp -a plugins/resonance_audio/lib/* $out/lib
+      cp -a plugins/resonance_audio/inc/* $out/include
+      install -Dm644 plugins/resonance_audio/license.txt -t $out/share/licenses/fmodstudioapi/resonance_audio
+    ''
+    + lib.optionalString withFmodHaptics ''
+      cp -a plugins/fmod_haptics/lib/* $out/lib
+    ''
+    + ''
+      runHook postInstall
+    '';
+
+  desktopItems =
+    lib.optional withFsbankTool (makeDesktopItem {
+      name = "fsbank";
+      exec = "fsbank_gui";
+      desktopName = "FSBank";
+      comment = "FMOD SoundBank Generator";
+      categories = [
+        "AudioVideo"
+        "Audio"
+      ];
+    })
+    ++ lib.optional withFmodProfiler (makeDesktopItem {
+      name = "fmodprofiler";
+      exec = "fmodprofiler";
+      desktopName = "FMOD Profiler";
+      categories = [
+        "AudioVideo"
+        "Audio"
+      ];
+    });
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = withFsbankTool && isLinux;
+  versionCheckProgram = "${placeholder "out"}/bin/fsbank";
+  versionCheckProgramArg = "-help";
+
+  meta = {
+    description = "Library for integration of the FMOD run-time with custom engines";
+    homepage = "https://www.fmod.com";
+    downloadPage = "https://www.fmod.com/download#fmodengine";
+    changelog = "https://www.fmod.com/docs/${finalAttrs.version}/api/welcome-revision-history.html";
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [ ulysseszhan ];
+    platforms = [
+      "x86_64-linux"
+      "i686-linux"
+      "aarch64-linux"
+      "armv7l-linux"
+      "x86_64-darwin"
+      "aarch64-darwin"
+    ];
+    sourceProvenance = with lib.sourceTypes; [
+      fromSource
+      binaryNativeCode
+    ];
+  };
+})
diff --git a/pkgs/by-name/fm/fmodstudioapi/update.sh b/pkgs/by-name/fm/fmodstudioapi/update.sh
new file mode 100755
index 000000000000..d2998a89deb8
--- /dev/null
+++ b/pkgs/by-name/fm/fmodstudioapi/update.sh
@@ -0,0 +1,50 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl jq
+
+# Do not put this update script to fmodstudioapi.passthru.updateScript because it needs user input
+
+set -euo pipefail
+
+attr() {
+  nix-instantiate --eval -A fmodstudioapi.$1 ${2:+--system $2} --json | jq -r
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
+  | jq -r '.downloads.categories[] | select(.title == "FMOD Engine") | .products[0].versions | max_by(.version) | .version')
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
