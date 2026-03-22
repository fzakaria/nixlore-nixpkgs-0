From: "Ulysses Zhan" <UlyssesZhan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libsteam_api: init at 1.65
Date: Sun, 22 Mar 2026 00:58:18 +0000
Message-ID: <502080.patch.7af425fa7925@nixpkgs.nixlore.dev>
In-Reply-To: <502080@nixpkgs.nixlore.dev>
References: <502080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502080/commits/7af425fa792537a57c044ea3a04b7dc8f3ca2d1e
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libsteam_api/package.nix | 86 ++++++++++++++++++++++++
 pkgs/by-name/li/libsteam_api/update.sh   | 26 +++++++
 2 files changed, 112 insertions(+)
 create mode 100644 pkgs/by-name/li/libsteam_api/package.nix
 create mode 100644 pkgs/by-name/li/libsteam_api/update.sh

diff --git a/pkgs/by-name/li/libsteam_api/package.nix b/pkgs/by-name/li/libsteam_api/package.nix
new file mode 100644
index 000000000000..eb127798b0d1
--- /dev/null
+++ b/pkgs/by-name/li/libsteam_api/package.nix
@@ -0,0 +1,86 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchzip,
+  autoPatchelfHook,
+  writeScript,
+  requireFile,
+}:
+
+let
+  os = {
+    i686-linux = "linux32";
+    x86_64-linux = "linux64";
+    aarch64-linux = "linuxarm64";
+    x86_64-darwin = "osx";
+    aarch64-darwin = "osx";
+  };
+in
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "libsteam_api";
+  version = "1.65";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = requireFile rec {
+    name = "steamworks_sdk_${lib.replaceString "." "" finalAttrs.version}.zip";
+    hashMode = "recursive";
+    hash = "sha256-crtTpsNg6cWTS5PoRAZh3VguZxEYtv4GhSKWs7Lrh2I=";
+    message = ''
+      Unfortunately, we cannot download file ${name} automatically
+      because it requires a logged-in Steam account.
+      Please go to https://partner.steamgames.com/downloads/list
+      to download it yourself, and add it to the Nix store using
+
+        nix-prefetch-url --type sha256 --unpack file:///path/to/${name}
+
+      Alternatively, you may use an unofficial mirror as long as
+      the hash matches, such as:
+
+        libsteam_api.overrideAttrs (prevAttrs: {
+          src = fetchFromGitHub {
+            owner = "UlyssesZh";
+            repo = "steamworks-sdk";
+            tag = "v''${prevAttrs.version}";
+            hash = prevAttrs.src.outputHash;
+          };
+        })
+    '';
+  };
+
+  nativeBuildInputs = [ autoPatchelfHook ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/{include/steam,lib}
+    cp -a public/steam/*.h $out/include/steam
+    cp -a redistributable_bin/${os.${stdenvNoCC.hostPlatform.system}}/* $out/lib
+
+    runHook postInstall
+  '';
+
+  outputs = [
+    "out"
+    "dev"
+  ];
+
+  passthru.updateScript = ./update.sh;
+
+  meta = {
+    description = "Library for interfacing with the Steamworks API";
+    homepage = "https://partner.steamgames.com/doc/sdk";
+    license = lib.licenses.unfreeRedistributable // {
+      fullName = "Valve Corporation Steamworks SDK Access Agreement";
+      shortName = "valveSDKLicense";
+      url = "https://partner.steamgames.com/documentation/sdk_access_agreement";
+    };
+    maintainers = with lib.maintainers; [ ulysseszhan ];
+    platforms = builtins.attrNames os;
+    sourceProvenance = with lib.sourceTypes; [
+      fromSource
+      binaryNativeCode
+    ];
+  };
+})
diff --git a/pkgs/by-name/li/libsteam_api/update.sh b/pkgs/by-name/li/libsteam_api/update.sh
new file mode 100644
index 000000000000..1d3cb65cde03
--- /dev/null
+++ b/pkgs/by-name/li/libsteam_api/update.sh
@@ -0,0 +1,26 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl jq nix-prefetch-git
+
+set -euo pipefail
+
+attr() {
+  nix-instantiate --eval --raw --attr "libsteam_api.$1"
+}
+
+githubMirror="UlyssesZh/steamworks-sdk"
+
+tag="$(curl -s ${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} https://api.github.com/repos/$githubMirror/tags \
+  | jq -r 'map(.name)[]' | sort -V | tail -n 1)"
+
+version="${tag#v}"
+oldVersion="$(attr version)"
+if [[ "$version" == "$oldVersion" ]]; then
+  echo "Already up to date ($version)" >&2
+  exit 0
+fi
+
+nixFile="$(attr meta.position | cut -d : -f 1)"
+sed -i -E "s|version = \"[^\"]+\";|version = \"$version\";|" "$nixFile"
+
+hash="$(nix-prefetch-git "https://github.com/$githubMirror.git" "$tag" --name "$(attr src.name)" | jq -r .hash)"
+sed -i -E "s|hash = \"[^\"]+\";|hash = \"$hash\";|" "$nixFile"
