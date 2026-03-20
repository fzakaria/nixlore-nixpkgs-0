From: "clementpoiret" <clement@linux.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] proton-pass-cli: fix never updated package
Date: Fri, 20 Mar 2026 08:46:15 +0000
Message-ID: <501557.patch.5d70c341f9cc@nixpkgs.nixlore.dev>
In-Reply-To: <501557@nixpkgs.nixlore.dev>
References: <501557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501557/commits/5d70c341f9cc14f6157c1070063d3503b69b0501
X-GitHub-Login: clementpoiret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/proton-pass-cli/package.nix | 16 +++++++++++++---
 1 file changed, 13 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pr/proton-pass-cli/package.nix b/pkgs/by-name/pr/proton-pass-cli/package.nix
index da098da08e9f..7067166ab475 100644
--- a/pkgs/by-name/pr/proton-pass-cli/package.nix
+++ b/pkgs/by-name/pr/proton-pass-cli/package.nix
@@ -37,9 +37,10 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
-  nativeCheckInputs = [
+  nativeInstallCheckInputs = [
     versionCheckHook
   ];
+  doInstallCheck = true;
   versionCheckProgram = "${placeholder "out"}/bin/pass-cli";
   versionCheckProgramArg = "--version";
 
@@ -71,13 +72,22 @@ stdenv.mkDerivation (finalAttrs: {
           common-updater-scripts
         ]
       }"
-      NEW_VERSION=$(curl --silent https://proton.me/download/pass-cli/versions.json | jq '.passCliVersions.version' --raw-output)
+      NEW_VERSION=$(curl --silent https://proton.me/download/pass-cli/versions.json \
+        | jq '.passCliVersions.version' --raw-output)
+
       if [[ "${finalAttrs.version}" = "$NEW_VERSION" ]]; then
           echo "No update available."
           exit 0
       fi
+
+      PKG_FILE="pkgs/by-name/pr/proton-pass-cli/package.nix"
       for platform in ${lib.escapeShellArgs finalAttrs.meta.platforms}; do
-        update-source-version "proton-pass-cli" "$NEW_VERSION" --ignore-same-version --source-key="sources.$platform"
+        # After iter 1 the version field already equals $NEW_VERSION.
+        # Reset it so update-source-version detects a diff and re-prefetches.
+        sed -i "s|version = \"$NEW_VERSION\"|version = \"${finalAttrs.version}\"|" \
+          "$PKG_FILE"
+        update-source-version "proton-pass-cli" "$NEW_VERSION" \
+          --source-key="sources.$platform"
       done
     '';
   };
