From: "yorenapu" <yorenapu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] postman: add updateScript
Date: Fri, 08 Aug 2025 23:56:27 +0000
Message-ID: <432129.patch.0c52deb25efb@nixpkgs.nixlore.dev>
In-Reply-To: <432129@nixpkgs.nixlore.dev>
References: <432129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432129/commits/0c52deb25efbee6a73a44c7416f155155eed8738
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/postman/darwin.nix  |  2 ++
 pkgs/by-name/po/postman/linux.nix   |  2 ++
 pkgs/by-name/po/postman/package.nix | 19 +++++++++++++++++++
 3 files changed, 23 insertions(+)

diff --git a/pkgs/by-name/po/postman/darwin.nix b/pkgs/by-name/po/postman/darwin.nix
index d7e1265d7cf5..f7d9723ebddd 100644
--- a/pkgs/by-name/po/postman/darwin.nix
+++ b/pkgs/by-name/po/postman/darwin.nix
@@ -4,6 +4,7 @@
   pname,
   version,
   src,
+  passthru,
   meta,
 }:
 
@@ -12,6 +13,7 @@ stdenvNoCC.mkDerivation {
     pname
     version
     src
+    passthru
     meta
     ;
 
diff --git a/pkgs/by-name/po/postman/linux.nix b/pkgs/by-name/po/postman/linux.nix
index 7536a76f81c1..876a6a55f207 100644
--- a/pkgs/by-name/po/postman/linux.nix
+++ b/pkgs/by-name/po/postman/linux.nix
@@ -49,6 +49,7 @@
   pname,
   version,
   src,
+  passthru,
   meta,
 }:
 
@@ -57,6 +58,7 @@ stdenv.mkDerivation {
     pname
     version
     src
+    passthru
     meta
     ;
 
diff --git a/pkgs/by-name/po/postman/package.nix b/pkgs/by-name/po/postman/package.nix
index 41ef3e402eb3..af3aa3a9e8e5 100644
--- a/pkgs/by-name/po/postman/package.nix
+++ b/pkgs/by-name/po/postman/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenvNoCC,
   fetchurl,
+  writeScript,
   callPackage,
 }:
 
@@ -33,6 +34,22 @@ let
       };
     };
 
+  passthru.updateScript = writeScript "update-postman" ''
+    #!/usr/bin/env nix-shell
+    #!nix-shell -i bash -p nix curl jq common-updater-scripts
+    set -eou pipefail
+    latestVersion=$(curl --fail --silent 'https://dl.pstmn.io/update/status?currentVersion=11.0.0&platform=osx_arm64' | jq --raw-output .version)
+    if [[ "$latestVersion" == "$UPDATE_NIX_OLD_VERSION" ]]; then
+      exit 0
+    fi
+    update-source-version postman $latestVersion
+    systems=$(nix eval --json -f . postman.meta.platforms | jq --raw-output '.[]')
+    for system in $systems; do
+      hash=$(nix --extra-experimental-features nix-command hash convert --to sri --hash-algo sha256 $(nix-prefetch-url $(nix eval --raw -f . postman.src.url --system "$system")))
+      update-source-version postman $latestVersion $hash --system=$system --ignore-same-version --ignore-same-hash
+    done
+  '';
+
   meta = {
     changelog = "https://www.postman.com/release-notes/postman-app/#${
       lib.replaceStrings [ "." ] [ "-" ] version
@@ -62,6 +79,7 @@ if stdenvNoCC.hostPlatform.isDarwin then
       pname
       version
       src
+      passthru
       meta
       ;
   }
@@ -71,6 +89,7 @@ else
       pname
       version
       src
+      passthru
       meta
       ;
   }
