From: "Tom van Dijk" <18gatenmaker6@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] jitsi-meet: 1.0.8043 -> 1.0.8792, from GitHub
Date: Sat, 19 Jul 2025 01:00:04 +0000
Message-ID: <426541.patch.3d52f4bb4abc@nixpkgs.nixlore.dev>
In-Reply-To: <426541@nixpkgs.nixlore.dev>
References: <426541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426541/commits/3d52f4bb4abcdebd21afda5698361f66938c36dd
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ji/jitsi-meet/package.nix | 44 ++++++++++++++++++++------
 pkgs/by-name/ji/jitsi-meet/update.sh   | 14 ++++----
 2 files changed, 41 insertions(+), 17 deletions(-)

diff --git a/pkgs/by-name/ji/jitsi-meet/package.nix b/pkgs/by-name/ji/jitsi-meet/package.nix
index 90cad423959c..623e554f0370 100644
--- a/pkgs/by-name/ji/jitsi-meet/package.nix
+++ b/pkgs/by-name/ji/jitsi-meet/package.nix
@@ -1,26 +1,50 @@
 {
   lib,
   stdenv,
-  fetchurl,
   nixosTests,
+
+  fetchFromGitHub,
+  fetchNpmDeps,
+  npmHooks,
+
+  libarchive,
+  nodejs,
+
   olm,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "jitsi-meet";
-  version = "1.0.8043";
+  version = "1.0.8792";
+
+  src = fetchFromGitHub {
+    owner = "jitsi";
+    repo = "jitsi-meet";
+    tag = lib.last (lib.splitVersion finalAttrs.version);
+    hash = "sha256-K4Xrse1kpNqlUChbQnAjP5lRCRuDfJKiN/022tCmMVQ=";
+  };
 
-  src = fetchurl {
-    url = "https://download.jitsi.org/jitsi-meet/src/jitsi-meet-${version}.tar.bz2";
-    sha256 = "XJlfCMQXnHjfHQhK916RXsdPzrU2U2IaOMiXIHL1sCI=";
+  env = {
+    makeFlags = "source-package";
+    makeCacheWritable = true;
+    npmDeps = fetchNpmDeps {
+      inherit (finalAttrs) src;
+      hash = "sha256-2NPfr3gskHz9zSGs//uzyCCuE+CZ295hhitDPlS9xuY=";
+    };
   };
 
-  dontBuild = true;
+  nativeBuildInputs = [
+    libarchive
+    nodejs
+    npmHooks.npmConfigHook
+  ];
 
+  # yes, the only way in the build system is to generate a tarball and extract
+  # it immediately after
   installPhase = ''
     runHook preInstall
-    mkdir $out
-    mv * $out/
+    mkdir -p $out
+    bsdtar -xf jitsi-meet.tar.bz2 -C $out --strip-components 1
     runHook postInstall
   '';
 
@@ -43,4 +67,4 @@ stdenv.mkDerivation rec {
     platforms = platforms.all;
     inherit (olm.meta) knownVulnerabilities;
   };
-}
+})
diff --git a/pkgs/by-name/ji/jitsi-meet/update.sh b/pkgs/by-name/ji/jitsi-meet/update.sh
index 1ccf45fd1a4c..12fb08e99c02 100755
--- a/pkgs/by-name/ji/jitsi-meet/update.sh
+++ b/pkgs/by-name/ji/jitsi-meet/update.sh
@@ -1,12 +1,12 @@
 #!/usr/bin/env nix-shell
-#!nix-shell -i bash -p curl pup common-updater-scripts
+#!nix-shell -i bash -p curl pup nix-update
 
 set -eu -o pipefail
 
-version="$(curl https://download.jitsi.org/stable/ | \
-    pup 'a[href] text{}' | \
-    awk -F'[_-]' '/jitsi-meet-web_/ {printf $4"\n"}' | \
-    sort -Vu | \
-    tail -n 1)"
+version="$(curl https://download.jitsi.org/jitsi-meet/src/ |
+  pup 'a[href] text{}' |
+  awk -F'-|.tar.bz2' '/jitsi-meet-/ {printf $3"\n"}' |
+  sort -Vu |
+  tail -n 1)"
 
-update-source-version jitsi-meet "$version"
+nix-update --version="$version" jitsi-meet
