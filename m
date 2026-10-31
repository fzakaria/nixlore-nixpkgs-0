From: "Aiden Schembri" <aidsch0605@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/16] chromium-hsts-preload-list: init at 151.0.7891.2
Date: Sat, 31 Oct 2026 14:36:37 +0000
Message-ID: <581424.patch.6caed837bc1d@nixpkgs.nixlore.dev>
In-Reply-To: <581424@nixpkgs.nixlore.dev>
References: <581424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581424/commits/6caed837bc1dd2e1f31666c870fc946e1c6e689b
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0c81eaadca25a8fcfeeb2a0dc46cb9a481d4ebf2)

Only backport the new data package and its Ladybird integration; leave
libhsts unchanged on the release branch.
---
 .../ch/chromium-hsts-preload-list/package.nix | 37 +++++++++++++++++++
 .../ch/chromium-hsts-preload-list/update.sh   | 17 +++++++++
 pkgs/by-name/la/ladybird/package.nix          | 10 +----
 3 files changed, 56 insertions(+), 8 deletions(-)
 create mode 100644 pkgs/by-name/ch/chromium-hsts-preload-list/package.nix
 create mode 100755 pkgs/by-name/ch/chromium-hsts-preload-list/update.sh

diff --git a/pkgs/by-name/ch/chromium-hsts-preload-list/package.nix b/pkgs/by-name/ch/chromium-hsts-preload-list/package.nix
new file mode 100644
index 000000000000..694535a8d51f
--- /dev/null
+++ b/pkgs/by-name/ch/chromium-hsts-preload-list/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "chromium-hsts-preload-list";
+  version = "151.0.7891.2";
+
+  src = fetchurl {
+    url = "https://raw.github.com/chromium/chromium/${finalAttrs.version}/net/http/transport_security_state_static.json";
+    hash = "sha256-YuiotSk0Lf3IHz/UjgCmU/brdB1lszob6DN4DXyjiWU=";
+  };
+
+  dontUnpack = true;
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm444 $src $out/share/chromium-hsts-preload-list/transport_security_state_static.json
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = ./update.sh;
+
+  meta = {
+    description = "Chromium HSTS preload list";
+    homepage = "https://www.chromium.org/hsts/";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ schembriaiden ];
+    platforms = lib.platforms.all;
+  };
+})
diff --git a/pkgs/by-name/ch/chromium-hsts-preload-list/update.sh b/pkgs/by-name/ch/chromium-hsts-preload-list/update.sh
new file mode 100755
index 000000000000..4fa1d3459839
--- /dev/null
+++ b/pkgs/by-name/ch/chromium-hsts-preload-list/update.sh
@@ -0,0 +1,17 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p common-updater-scripts curl jq nix
+
+set -euo pipefail
+
+latest_version=$(
+    curl -s ${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} "https://api.github.com/repos/chromium/chromium/tags" \
+        | jq -r 'map(select(.prerelease | not)) | .[1].name'
+)
+
+hash=$(
+    nix-prefetch-url "https://raw.github.com/chromium/chromium/$latest_version/net/http/transport_security_state_static.json"
+)
+sri_hash=$(nix hash convert --hash-algo sha256 --to sri "$hash")
+
+cd "$(dirname "$0")/../../../.."
+update-source-version chromium-hsts-preload-list "$latest_version" "$sri_hash"
diff --git a/pkgs/by-name/la/ladybird/package.nix b/pkgs/by-name/la/ladybird/package.nix
index cb6b9e6502d2..bd4f72a40a78 100644
--- a/pkgs/by-name/la/ladybird/package.nix
+++ b/pkgs/by-name/la/ladybird/package.nix
@@ -3,11 +3,11 @@
   stdenv,
   fetchFromGitHub,
   fetchpatch,
-  fetchurl,
   unicode-emoji,
   unicode-character-database,
   unicode-idna,
   publicsuffix-list,
+  chromium-hsts-preload-list,
   cmake,
   ninja,
   pkg-config,
@@ -44,12 +44,6 @@
   simdjson,
 }:
 
-let
-  hstsPreloadData = fetchurl {
-    url = "https://raw.githubusercontent.com/chromium/chromium/aa04f175415addb04bb78936b0d8b973fbd8ea61/net/http/transport_security_state_static.json";
-    hash = "sha256-TKcPBRVxoZgka8M3vTV/dZ+4+f3t2+ZrZZYJl1QO4WM=";
-  };
-in
 stdenv.mkDerivation (finalAttrs: {
   pname = "ladybird";
   version = "0-unstable-2026-06-05";
@@ -97,7 +91,7 @@ stdenv.mkDerivation (finalAttrs: {
     cp ${publicsuffix-list}/share/publicsuffix/public_suffix_list.dat build/Caches/PublicSuffix
 
     mkdir build/Caches/HSTSPreload
-    cp ${hstsPreloadData} build/Caches/HSTSPreload/transport_security_state_static.json
+    cp ${chromium-hsts-preload-list}/share/chromium-hsts-preload-list/transport_security_state_static.json build/Caches/HSTSPreload
   '';
 
   nativeBuildInputs = [
