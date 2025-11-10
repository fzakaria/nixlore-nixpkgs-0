From: =?utf-8?q?Janne_He=C3=9F?= <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "jitsi-meet: 1.0.8043 -> 1.0.8792, from GitHub"
Date: Mon, 10 Nov 2025 17:04:51 +0000
Message-ID: <460401.patch.cf55bd08a8fd@nixpkgs.nixlore.dev>
In-Reply-To: <460401@nixpkgs.nixlore.dev>
References: <460401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460401/commits/cf55bd08a8fd0dae4c94b63031770e340b840b09
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../el/element-web-unwrapped/package.nix      |  2 +-
 pkgs/by-name/ji/jitsi-meet/package.nix        | 52 +++++--------------
 pkgs/by-name/ji/jitsi-meet/update.sh          | 14 ++---
 3 files changed, 22 insertions(+), 46 deletions(-)

diff --git a/pkgs/by-name/el/element-web-unwrapped/package.nix b/pkgs/by-name/el/element-web-unwrapped/package.nix
index 577dcd831cc4..284a790e4a05 100644
--- a/pkgs/by-name/el/element-web-unwrapped/package.nix
+++ b/pkgs/by-name/el/element-web-unwrapped/package.nix
@@ -55,7 +55,7 @@ stdenv.mkDerivation (
       runHook preInstall
 
       cp -R webapp $out
-      cp ${jitsi-meet}/libs/external_api.min.js $out/jitsi_external_api.min.js
+      tar --extract --to-stdout --file ${jitsi-meet.src} jitsi-meet/libs/external_api.min.js > $out/jitsi_external_api.min.js
       echo "${finalAttrs.version}" > "$out/version"
       jq -s '.[0] * $conf' "config.sample.json" --argjson "conf" '${builtins.toJSON noPhoningHome}' > "$out/config.json"
 
diff --git a/pkgs/by-name/ji/jitsi-meet/package.nix b/pkgs/by-name/ji/jitsi-meet/package.nix
index 50425b233027..90cad423959c 100644
--- a/pkgs/by-name/ji/jitsi-meet/package.nix
+++ b/pkgs/by-name/ji/jitsi-meet/package.nix
@@ -1,50 +1,26 @@
 {
   lib,
   stdenv,
+  fetchurl,
   nixosTests,
-
-  fetchFromGitHub,
-  fetchNpmDeps,
-  npmHooks,
-
-  libarchive,
-  nodejs,
-
   olm,
 }:
 
-stdenv.mkDerivation (finalAttrs: {
+stdenv.mkDerivation rec {
   pname = "jitsi-meet";
-  version = "1.0.8792";
-
-  src = fetchFromGitHub {
-    owner = "jitsi";
-    repo = "jitsi-meet";
-    tag = lib.last (lib.splitVersion finalAttrs.version);
-    hash = "sha256-K4Xrse1kpNqlUChbQnAjP5lRCRuDfJKiN/022tCmMVQ=";
-  };
+  version = "1.0.8043";
 
-  env = {
-    makeFlags = "source-package";
-    makeCacheWritable = true;
-    npmDeps = fetchNpmDeps {
-      inherit (finalAttrs) src;
-      hash = "sha256-2NPfr3gskHz9zSGs//uzyCCuE+CZ295hhitDPlS9xuY=";
-    };
+  src = fetchurl {
+    url = "https://download.jitsi.org/jitsi-meet/src/jitsi-meet-${version}.tar.bz2";
+    sha256 = "XJlfCMQXnHjfHQhK916RXsdPzrU2U2IaOMiXIHL1sCI=";
   };
 
-  nativeBuildInputs = [
-    libarchive
-    nodejs
-    npmHooks.npmConfigHook
-  ];
+  dontBuild = true;
 
-  # yes, the only way in the build system is to generate a tarball and extract
-  # it immediately after
   installPhase = ''
     runHook preInstall
-    mkdir -p $out
-    bsdtar -xf jitsi-meet.tar.bz2 -C $out --strip-components 1
+    mkdir $out
+    mv * $out/
     runHook postInstall
   '';
 
@@ -55,16 +31,16 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru.updateScript = ./update.sh;
 
-  meta = {
+  meta = with lib; {
     description = "Secure, Simple and Scalable Video Conferences";
     longDescription = ''
       Jitsi Meet is an open-source (Apache) WebRTC JavaScript application that uses Jitsi Videobridge
       to provide high quality, secure and scalable video conferences.
     '';
     homepage = "https://github.com/jitsi/jitsi-meet";
-    license = lib.licenses.asl20;
-    teams = [ lib.teams.jitsi ];
-    inherit (nodejs.meta) platforms;
+    license = licenses.asl20;
+    teams = [ teams.jitsi ];
+    platforms = platforms.all;
     inherit (olm.meta) knownVulnerabilities;
   };
-})
+}
diff --git a/pkgs/by-name/ji/jitsi-meet/update.sh b/pkgs/by-name/ji/jitsi-meet/update.sh
index 12fb08e99c02..1ccf45fd1a4c 100755
--- a/pkgs/by-name/ji/jitsi-meet/update.sh
+++ b/pkgs/by-name/ji/jitsi-meet/update.sh
@@ -1,12 +1,12 @@
 #!/usr/bin/env nix-shell
-#!nix-shell -i bash -p curl pup nix-update
+#!nix-shell -i bash -p curl pup common-updater-scripts
 
 set -eu -o pipefail
 
-version="$(curl https://download.jitsi.org/jitsi-meet/src/ |
-  pup 'a[href] text{}' |
-  awk -F'-|.tar.bz2' '/jitsi-meet-/ {printf $3"\n"}' |
-  sort -Vu |
-  tail -n 1)"
+version="$(curl https://download.jitsi.org/stable/ | \
+    pup 'a[href] text{}' | \
+    awk -F'[_-]' '/jitsi-meet-web_/ {printf $4"\n"}' | \
+    sort -Vu | \
+    tail -n 1)"
 
-nix-update --version="$version" jitsi-meet
+update-source-version jitsi-meet "$version"
