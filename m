From: "qzylinra" <qzylinra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] freelens-bin: 1.7.0 -> 1.8.0
Date: Tue, 20 Jan 2026 23:39:03 +0000
Message-ID: <482120.patch.0725f5a5804f@nixpkgs.nixlore.dev>
In-Reply-To: <482120@nixpkgs.nixlore.dev>
References: <482120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482120/commits/0725f5a5804f3f674ac7d7ea83ed1c9308f33ddd
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/freelens-bin/darwin.nix  |  4 ++-
 pkgs/by-name/fr/freelens-bin/linux.nix   |  2 ++
 pkgs/by-name/fr/freelens-bin/package.nix | 34 ++++++++++++++++++++----
 3 files changed, 34 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/fr/freelens-bin/darwin.nix b/pkgs/by-name/fr/freelens-bin/darwin.nix
index 4d1b95906af5..546eeecf1639 100644
--- a/pkgs/by-name/fr/freelens-bin/darwin.nix
+++ b/pkgs/by-name/fr/freelens-bin/darwin.nix
@@ -3,6 +3,7 @@
   pname,
   version,
   src,
+  passthru,
   meta,
   undmg,
 }:
@@ -12,6 +13,7 @@ stdenvNoCC.mkDerivation {
     pname
     version
     src
+    passthru
     meta
     ;
 
@@ -23,7 +25,7 @@ stdenvNoCC.mkDerivation {
     runHook preInstall
 
     mkdir -p "$out/Applications"
-    cp -R "Lens.app" "$out/Applications/Lens.app"
+    cp -R "Freelens.app" "$out/Applications/Freelens.app"
 
     runHook postInstall
   '';
diff --git a/pkgs/by-name/fr/freelens-bin/linux.nix b/pkgs/by-name/fr/freelens-bin/linux.nix
index bb3731be8fb3..758134cbef62 100644
--- a/pkgs/by-name/fr/freelens-bin/linux.nix
+++ b/pkgs/by-name/fr/freelens-bin/linux.nix
@@ -2,6 +2,7 @@
   pname,
   version,
   src,
+  passthru,
   meta,
   appimageTools,
   makeWrapper,
@@ -15,6 +16,7 @@ appimageTools.wrapType2 {
     pname
     version
     src
+    passthru
     meta
     ;
 
diff --git a/pkgs/by-name/fr/freelens-bin/package.nix b/pkgs/by-name/fr/freelens-bin/package.nix
index 56f6e955226c..b81d7a082d89 100644
--- a/pkgs/by-name/fr/freelens-bin/package.nix
+++ b/pkgs/by-name/fr/freelens-bin/package.nix
@@ -6,29 +6,33 @@
   appimageTools,
   makeWrapper,
   undmg,
+  writeShellScript,
+  nix-update,
+  jq,
+  common-updater-scripts,
 }:
 
 let
 
   pname = "freelens-bin";
-  version = "1.7.0";
+  version = "1.8.0";
 
   sources = {
     x86_64-linux = {
       url = "https://github.com/freelensapp/freelens/releases/download/v${version}/Freelens-${version}-linux-amd64.AppImage";
-      hash = "sha256-VeWTfJf66Cq4ZyR/mO0kzm8wD+Auo1MZvXPYC1Bbf7U=";
+      hash = "sha256-sgbsGUp/TKQZhPZgMpbIJy7n+BW0UGkp55jFHLO5T8s=";
     };
     aarch64-linux = {
       url = "https://github.com/freelensapp/freelens/releases/download/v${version}/Freelens-${version}-linux-arm64.AppImage";
-      hash = "sha256-KzX9GEaAVRWUYjaj31PVc4OQvFScXsZqZMR+baPADZA=";
+      hash = "sha256-8yAL+JxxjZ3XZOy+HCH5HfkZYr+84OoekTVcH3s6AsU=";
     };
     x86_64-darwin = {
       url = "https://github.com/freelensapp/freelens/releases/download/v${version}/Freelens-${version}-macos-amd64.dmg";
-      hash = "sha256-qtfOf14gmH4HAA/UZ86QR1sA75lzXVaoWNb0N+mJWPw=";
+      hash = "sha256-1htSmQ+p7LMziwroG4aVY7HV1ZoLZ1YBDw2EHI4bh+k=";
     };
     aarch64-darwin = {
       url = "https://github.com/freelensapp/freelens/releases/download/v${version}/Freelens-${version}-macos-arm64.dmg";
-      hash = "sha256-U6Oj+ip/srVzfyE04rJSZgaAtIt7y0X8nLgHeIvB/So=";
+      hash = "sha256-JFhzIhqdvcY3ssbKBoKyEcnX65C9OyVfTnGuuZJDAuw=";
     };
   };
 
@@ -36,6 +40,24 @@ let
     inherit (sources.${stdenv.system} or (throw "Unsupported system: ${stdenv.system}")) url hash;
   };
 
+  passthru = {
+    updateScript = writeShellScript "update-freelens-bin" ''
+      ${lib.getExe nix-update} freelens-bin --override-filename pkgs/by-name/fr/freelens-bin/package.nix
+      latestVersion=$(nix eval --log-format raw --raw --file default.nix freelens-bin.version)
+      if [[ "$latestVersion" == "$UPDATE_NIX_OLD_VERSION" ]]; then
+        exit 0
+      fi
+      systems=$(nix eval --json -f . freelens-bin.meta.platforms | ${lib.getExe jq} --raw-output '.[]')
+      for system in $systems; do
+        hash=$(nix store prefetch-file --json $(nix eval --raw -f . freelens-bin.src.url --system "$system") | ${lib.getExe jq} --raw-output .hash)
+        ${lib.getExe' common-updater-scripts "update-source-version"} freelens-bin $latestVersion $hash --system=$system --ignore-same-version --ignore-same-hash
+      done
+    '';
+  }
+  // lib.optionalAttrs stdenv.hostPlatform.isLinux {
+    inherit src;
+  };
+
   meta = {
     description = "Free IDE for Kubernetes";
     longDescription = ''
@@ -57,6 +79,7 @@ if stdenv.hostPlatform.isDarwin then
       pname
       version
       src
+      passthru
       meta
       undmg
       ;
@@ -67,6 +90,7 @@ else
       pname
       version
       src
+      passthru
       meta
       appimageTools
       makeWrapper
