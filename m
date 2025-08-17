From: "qzylinra" <qzylinra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] postman: fix
Date: Sun, 17 Aug 2025 22:27:23 +0000
Message-ID: <434576.patch.320b0a526686@nixpkgs.nixlore.dev>
In-Reply-To: <434576@nixpkgs.nixlore.dev>
References: <434576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434576/commits/320b0a52668600d948f2b3572d10aae0cd20d04a
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/postman/darwin.nix  |  2 ++
 pkgs/by-name/po/postman/linux.nix   |  2 ++
 pkgs/by-name/po/postman/package.nix | 25 ++++++++++++++++++++++---
 3 files changed, 26 insertions(+), 3 deletions(-)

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
index c8689338e6bf..fda3daa7bcd0 100644
--- a/pkgs/by-name/po/postman/package.nix
+++ b/pkgs/by-name/po/postman/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenvNoCC,
   fetchurl,
+  writeScript,
   callPackage,
 }:
 
@@ -26,13 +27,29 @@ let
       name = "postman-${version}.${if stdenvNoCC.hostPlatform.isLinux then "tar.gz" else "zip"}";
       url = "https://dl.pstmn.io/download/version/${version}/${system}";
       hash = selectSystem {
-        aarch64-darwin = "sha256-DNhTzTul3SZSsqc3g1oOSSl1sGQ3t6FD5bbL4dMHzEk=";
-        aarch64-linux = "sha256-8CaqyMuZEcdgKfE2OxHCEAVsTFBtFDOfdHfTWASJAU4=";
-        x86_64-darwin = "sha256-cRHyqNBW/1l2VsK89ue2K+X/Uszpzu9wXg4O91Adfy4=";
+        aarch64-darwin = "sha256-J6vJNTfkBdPXUp3H3GmT85fnvNCs1xcgH+xa4StwPio=";
+        aarch64-linux = "sha256-4AaG5ifi/x0rftT3iKSERMvlGBKYrLZrnZIKvwlnqWg=";
+        x86_64-darwin = "sha256-YhdmpNl3TKJlVDG2UAAX4lAVSGdHBAQxFtjTqyMuHdw=";
         x86_64-linux = "sha256-qoEShs3JJ51UOEdhDcFWd2qiMgd1RPdsMql1HqK7Q3s=";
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
