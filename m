From: "Maxim Schuwalow" <maxim.schuwalow@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ferdium: 7.1.1 -> 7.1.2
Date: Wed, 12 Aug 2026 15:44:46 +0000
Message-ID: <551925.patch.4a9122c5ea7f@nixpkgs.nixlore.dev>
In-Reply-To: <551925@nixpkgs.nixlore.dev>
References: <551925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551925/commits/4a9122c5ea7fc117a076359cce2020e921661553
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9df36e71d3c81ce2b845206efec0faac0f8ae318)
---
 .../instant-messengers/ferdium/default.nix    | 37 +++++++++++++++----
 .../instant-messengers/ferdium/update.sh      | 12 ------
 2 files changed, 29 insertions(+), 20 deletions(-)
 delete mode 100755 pkgs/applications/networking/instant-messengers/ferdium/update.sh

diff --git a/pkgs/applications/networking/instant-messengers/ferdium/default.nix b/pkgs/applications/networking/instant-messengers/ferdium/default.nix
index e552f292ef70..625d389b93e6 100644
--- a/pkgs/applications/networking/instant-messengers/ferdium/default.nix
+++ b/pkgs/applications/networking/instant-messengers/ferdium/default.nix
@@ -4,26 +4,35 @@
   fetchurl,
   libxshmfence,
   stdenv,
+  writeShellScript,
+  nix-update,
+  jq,
+  nix,
+  common-updater-scripts,
 }:
 
 let
+  inherit (stdenv.hostPlatform) system;
+  throwSystem = throw "ferdium: arch ${system} not supported";
+
   arch =
     {
       x86_64-linux = "amd64";
       aarch64-linux = "arm64";
     }
-    ."${stdenv.hostPlatform.system}" or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
+    .${system} or throwSystem;
+
   hash =
     {
-      amd64-linux_hash = "sha256-1jXo8MMk2EEkLo0n4ICmGJteKProLYKkMF//g63frHs=";
-      arm64-linux_hash = "sha256-jYDGVZhL0bswowm1H/4aa35lNJalil6ymV34NQM5Gfc=";
+      x86_64-linux = "sha256-ODQKFjBa2riJY26aPaAfLzuCyLYkB5oYSxIE28nMmwY=";
+      aarch64-linux = "sha256-CYHoTw6JUyU63iTd9tAbfWVnb48WcZgGtjthqnlAD8I=";
     }
-    ."${arch}-linux_hash";
+    .${system} or throwSystem;
 in
 mkFranzDerivation rec {
   pname = "ferdium";
   name = "Ferdium";
-  version = "7.1.1";
+  version = "7.1.2";
   src = fetchurl {
     url = "https://github.com/ferdium/ferdium-app/releases/download/v${version}/Ferdium-linux-${version}-${arch}.deb";
     inherit hash;
@@ -31,9 +40,21 @@ mkFranzDerivation rec {
 
   extraBuildInputs = [ libxshmfence ];
 
-  passthru = {
-    updateScript = ./update.sh;
-  };
+  passthru.updateScript = writeShellScript "update-ferdium" ''
+    ${lib.getExe nix-update} ferdium --no-src --override-filename pkgs/applications/networking/instant-messengers/ferdium/default.nix
+    latestVersion=$(nix eval --raw --file . ferdium.version)
+    if [[ "$latestVersion" == "$UPDATE_NIX_OLD_VERSION" ]]; then
+      exit 0
+    fi
+    for system in x86_64-linux aarch64-linux; do
+      hash=$(${lib.getExe nix} store prefetch-file --json \
+        "$(nix eval --raw --file . ferdium.src.url --argstr system "$system")" \
+        | ${lib.getExe jq} --raw-output .hash)
+      ${lib.getExe' common-updater-scripts "update-source-version"} \
+        ferdium "$latestVersion" "$hash" --system="$system" \
+        --ignore-same-version --ignore-same-hash
+    done
+  '';
 
   meta = {
     description = "All your services in one place built by the community";
diff --git a/pkgs/applications/networking/instant-messengers/ferdium/update.sh b/pkgs/applications/networking/instant-messengers/ferdium/update.sh
deleted file mode 100755
index baae211ee9bd..000000000000
--- a/pkgs/applications/networking/instant-messengers/ferdium/update.sh
+++ /dev/null
@@ -1,12 +0,0 @@
-#!/usr/bin/env nix-shell
-#!nix-shell -i bash -p git bash curl jq nix-update
-
-set -xe
-
-dirname="$(dirname "$0")"
-
-latestTag=$(curl https://api.github.com/repos/ferdium/ferdium-app/releases/latest | jq -r ".tag_name")
-latestVersion="$(expr $latestTag : 'v\(.*\)')"
-
-nix-update --version "$latestVersion" --system aarch64-linux --override-filename "$dirname/default.nix" ferdium
-nix-update --version skip --system x86_64-linux --override-filename "$dirname/default.nix" ferdium
