From: "azahi" <azat@bahawi.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opengothic: 1.0.3549 -> 1.0.3756
Date: Sun, 17 May 2026 22:01:18 +0000
Message-ID: <521384.patch.59072bd7c0f9@nixpkgs.nixlore.dev>
In-Reply-To: <521384@nixpkgs.nixlore.dev>
References: <521384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521384/commits/59072bd7c0f9897dfb3f66b410dd84dbc3093f49
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opengothic/package.nix | 23 +++++++----------------
 pkgs/by-name/op/opengothic/update.sh   | 19 +++++++++++++++++++
 2 files changed, 26 insertions(+), 16 deletions(-)
 create mode 100755 pkgs/by-name/op/opengothic/update.sh

diff --git a/pkgs/by-name/op/opengothic/package.nix b/pkgs/by-name/op/opengothic/package.nix
index 53013299c158..cdf70ae31af8 100644
--- a/pkgs/by-name/op/opengothic/package.nix
+++ b/pkgs/by-name/op/opengothic/package.nix
@@ -4,12 +4,11 @@
   fetchFromGitHub,
   glslang,
   lib,
+  libglvnd,
   libx11,
   libxcursor,
-  libglvnd,
   makeWrapper,
   ninja,
-  nix-update-script,
   stdenv,
   vulkan-headers,
   vulkan-loader,
@@ -17,14 +16,14 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "opengothic";
-  version = "1.0.3549";
+  version = "1.0.3756";
 
   src = fetchFromGitHub {
     owner = "Try";
     repo = "OpenGothic";
-    tag = "opengothic-v${finalAttrs.version}";
+    rev = "refs/tags/v0.92";
     fetchSubmodules = true;
-    hash = "sha256-dXKZPfV434HHVPgulZZEKhypR6q+uACgmoNWvNQv92w=";
+    hash = "sha256-6HCBmSjzV3nVDuD/7im6NtWLkDu+V+in2lUloEhp3Cc=";
   };
 
   nativeBuildInputs = [
@@ -36,24 +35,18 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     alsa-lib
+    libglvnd
     libx11
     libxcursor
-    libglvnd
     vulkan-headers
     vulkan-loader
     vulkan-validation-layers
   ];
 
-  postPatch = ''
-    substituteInPlace CMakeLists.txt \
-      --replace-fail "-Werror" ""
-  '';
-
   installPhase = ''
     runHook preInstall
 
     install -Dm755 -t $out/bin opengothic/Gothic2Notr
-    install -Dm755 -t $out/lib opengothic/libTempest.so
 
     runHook postInstall
   '';
@@ -63,15 +56,13 @@ stdenv.mkDerivation (finalAttrs: {
       --prefix LD_PRELOAD : "${lib.getLib alsa-lib}/lib/libasound.so.2"
   '';
 
-  passthru.updateScript = nix-update-script {
-    extraArgs = [ "--version-regex=^opengothic-v(.*)$" ];
-  };
+  passthru.updateScript = ./update.sh;
 
   meta = {
     description = "Open source re-implementation of Gothic 2: Night of the Raven";
     homepage = "https://github.com/Try/OpenGothic";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ azahi ];
+    maintainers = [ lib.maintainers.azahi ];
     platforms = lib.platforms.linux;
     mainProgram = "Gothic2Notr";
   };
diff --git a/pkgs/by-name/op/opengothic/update.sh b/pkgs/by-name/op/opengothic/update.sh
new file mode 100755
index 000000000000..2b60036e784e
--- /dev/null
+++ b/pkgs/by-name/op/opengothic/update.sh
@@ -0,0 +1,19 @@
+#!/usr/bin/env nix-shell
+#! nix-shell -p curl jq common-updater-scripts
+#! nix-shell -i bash
+
+set -euo pipefail
+
+release="$(
+  curl -s -f \
+    ${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} \
+    "https://api.github.com/repos/Try/OpenGothic/releases?per_page=1" |
+    jq -r 'first | {version: .name, tag: .tag_name}'
+)"
+version="$(jq -r .version <<<"$release")"
+tag="$(jq -r .tag <<<"$release")"
+
+update-source-version opengothic "${version//opengothic-v/}" \
+  --file=pkgs/by-name/op/opengothic/package.nix \
+  --rev="refs/tags/$tag" \
+  --print-changes
