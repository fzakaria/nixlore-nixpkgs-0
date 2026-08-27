From: "Stephen" <bystephenx@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] rockxy: init at 0.36.0+53
Date: Thu, 27 Aug 2026 02:59:42 +0000
Message-ID: <556901.patch.dc4984b842f8@nixpkgs.nixlore.dev>
In-Reply-To: <556901@nixpkgs.nixlore.dev>
References: <556901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556901/commits/dc4984b842f8ae64c9540cce65be0e727aea3c28
X-GitHub-Login: LocNguyenHuu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-5)
---
 pkgs/by-name/ro/rockxy/package.nix | 90 ++++++++++++++++++++++++++++++
 1 file changed, 90 insertions(+)
 create mode 100644 pkgs/by-name/ro/rockxy/package.nix

diff --git a/pkgs/by-name/ro/rockxy/package.nix b/pkgs/by-name/ro/rockxy/package.nix
new file mode 100644
index 000000000000..a5ed5ea0497e
--- /dev/null
+++ b/pkgs/by-name/ro/rockxy/package.nix
@@ -0,0 +1,90 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+  undmg,
+  versionCheckHook,
+  writeShellScript,
+  re-plistbuddy,
+  writeShellApplication,
+  cacert,
+  common-updater-scripts,
+  curl,
+  jq,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "rockxy";
+  version = "0.36.0+53";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src =
+    let
+      versionParts = lib.splitString "+" finalAttrs.version;
+      releaseVersion = lib.elemAt versionParts 0;
+      buildVersion = lib.elemAt versionParts 1;
+    in
+    fetchurl {
+      url = "https://github.com/RockxyApp/Rockxy/releases/download/v${releaseVersion}/Rockxy-${releaseVersion}-${buildVersion}.dmg";
+      hash = "sha256-e377Im79wofk/zaXmIUnjT9t1KovgzZdypc6RZ4FNoU=";
+    };
+
+  dontPatch = true;
+  dontConfigure = true;
+  dontBuild = true;
+  dontFixup = true;
+
+  nativeBuildInputs = [ undmg ];
+
+  sourceRoot = ".";
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p "$out/Applications"
+    cp -R Rockxy.app "$out/Applications/"
+
+    runHook postInstall
+  '';
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgram = writeShellScript "rockxy-version-check" ''
+    shortVersion="$(${lib.getExe' re-plistbuddy "PlistBuddy"} -c "Print :CFBundleShortVersionString" "$1")"
+    buildVersion="$(${lib.getExe' re-plistbuddy "PlistBuddy"} -c "Print :CFBundleVersion" "$1")"
+    printf '%s+%s\n' "$shortVersion" "$buildVersion"
+  '';
+  versionCheckProgramArg = [
+    "${placeholder "out"}/Applications/Rockxy.app/Contents/Info.plist"
+  ];
+  doInstallCheck = true;
+
+  passthru.updateScript = lib.getExe (writeShellApplication {
+    name = "rockxy-update-script";
+    runtimeInputs = [
+      cacert
+      common-updater-scripts
+      curl
+      jq
+    ];
+    text = ''
+      metadata="$(curl --fail --silent --show-error \
+        https://raw.githubusercontent.com/RockxyApp/Rockxy/main/releases/latest.json)"
+      releaseVersion="$(jq --exit-status --raw-output '.version' <<< "$metadata")"
+      buildVersion="$(jq --exit-status --raw-output '.build' <<< "$metadata")"
+      update-source-version rockxy "$releaseVersion+$buildVersion"
+    '';
+  });
+
+  meta = {
+    description = "Native macOS HTTP/S and WebSocket debugging proxy";
+    homepage = "https://rockxy.io/";
+    changelog = "https://github.com/RockxyApp/Rockxy/releases/tag/v${lib.elemAt (lib.splitString "+" finalAttrs.version) 0}";
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [ locnguyenhuu ];
+    platforms = [ "aarch64-darwin" ];
+    hydraPlatforms = [ ];
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+  };
+})
