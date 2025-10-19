From: "ElXreno" <elxreno@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] lens-desktop: add update script
Date: Sun, 19 Oct 2025 09:17:45 +0000
Message-ID: <453474.patch.ab1e02a925c4@nixpkgs.nixlore.dev>
In-Reply-To: <453474@nixpkgs.nixlore.dev>
References: <453474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453474/commits/ab1e02a925c4eba5974d20e6e9dffba84f5031dd
X-GitHub-Login: ElXreno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/le/lens/darwin.nix  |  2 ++
 pkgs/by-name/le/lens/linux.nix   |  2 ++
 pkgs/by-name/le/lens/package.nix | 41 ++++++++++++++++++++++++++++++++
 3 files changed, 45 insertions(+)

diff --git a/pkgs/by-name/le/lens/darwin.nix b/pkgs/by-name/le/lens/darwin.nix
index 3acc21000c51..d75ba1049dc1 100644
--- a/pkgs/by-name/le/lens/darwin.nix
+++ b/pkgs/by-name/le/lens/darwin.nix
@@ -3,6 +3,7 @@
   pname,
   version,
   src,
+  passthru,
   meta,
   undmg,
 }:
@@ -12,6 +13,7 @@ stdenv.mkDerivation {
     pname
     version
     src
+    passthru
     meta
     ;
 
diff --git a/pkgs/by-name/le/lens/linux.nix b/pkgs/by-name/le/lens/linux.nix
index e101ab53556c..4005dc5d7b8e 100644
--- a/pkgs/by-name/le/lens/linux.nix
+++ b/pkgs/by-name/le/lens/linux.nix
@@ -2,6 +2,7 @@
   pname,
   version,
   src,
+  passthru,
   meta,
   appimageTools,
   makeWrapper,
@@ -18,6 +19,7 @@ appimageTools.wrapType2 {
     pname
     version
     src
+    passthru
     meta
     ;
 
diff --git a/pkgs/by-name/le/lens/package.nix b/pkgs/by-name/le/lens/package.nix
index d4aba1010a96..b25dde677b53 100644
--- a/pkgs/by-name/le/lens/package.nix
+++ b/pkgs/by-name/le/lens/package.nix
@@ -3,6 +3,10 @@
   callPackage,
   fetchurl,
   lib,
+  writeShellApplication,
+  common-updater-scripts,
+  curl,
+  jq,
 }:
 
 let
@@ -29,6 +33,41 @@ let
     inherit (sources.${stdenv.system} or (throw "Unsupported system: ${stdenv.system}")) url hash;
   };
 
+  passthru = {
+    updateScript = writeShellApplication {
+      name = "update-lens";
+      runtimeInputs = [
+        common-updater-scripts
+        curl
+        jq
+      ];
+      text = ''
+        linux=$(curl -sSfL https://api.k8slens.dev/binaries/latest-linux.json)
+        mac=$(curl -sSfL https://api.k8slens.dev/binaries/latest-mac.json)
+
+        linuxVersion=$(jq -r '.version' <<<"$linux")
+        macVersion=$(jq -r '.version' <<<"$mac")
+        if [[ "$linuxVersion" != "$macVersion" ]]; then
+          echo "error: linux and mac manifest versions differ: $linuxVersion vs $macVersion" >&2
+          exit 1
+        fi
+        version=''${linuxVersion%-latest}
+
+        hashFor() {
+          echo "sha512-$(jq -r --arg s "$2" '[.files[] | select(.url | endswith($s))][0].sha512' <<<"$1")"
+        }
+
+        update() {
+          update-source-version lens "$version" "$2" --system="$1" --ignore-same-version --ignore-same-hash
+        }
+
+        update x86_64-linux   "$(hashFor "$linux" .AppImage)"
+        update x86_64-darwin  "$(hashFor "$mac"   -latest.dmg)"
+        update aarch64-darwin "$(hashFor "$mac"   -arm64.dmg)"
+      '';
+    };
+  };
+
   meta = {
     description = "Kubernetes IDE";
     homepage = "https://k8slens.dev/";
@@ -48,6 +87,7 @@ if stdenv.hostPlatform.isDarwin then
       pname
       version
       src
+      passthru
       meta
       ;
   }
@@ -57,6 +97,7 @@ else
       pname
       version
       src
+      passthru
       meta
       ;
   }
