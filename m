From: "maximsmol" <maximsmol@noreply.codeberg.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aptakube: 1.13.0 -> 1.18.8
Date: Wed, 29 Jul 2026 04:39:38 +0000
Message-ID: <546959.patch.8b58cb401d2e@nixpkgs.nixlore.dev>
In-Reply-To: <546959@nixpkgs.nixlore.dev>
References: <546959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546959/commits/8b58cb401d2e9545b0c39171d7e2449f955024ed
X-GitHub-Login: maximsmol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Modernize the derivation and add an update script.

Release notes:
https://github.com/aptakube/aptakube/releases/tag/1.18.8
---
 pkgs/by-name/ap/aptakube/darwin.nix  |  36 ------
 pkgs/by-name/ap/aptakube/linux.nix   |  43 -------
 pkgs/by-name/ap/aptakube/package.nix | 162 ++++++++++++++++++++++-----
 pkgs/by-name/ap/aptakube/update.sh   | 108 ++++++++++++++++++
 4 files changed, 241 insertions(+), 108 deletions(-)
 delete mode 100644 pkgs/by-name/ap/aptakube/darwin.nix
 delete mode 100644 pkgs/by-name/ap/aptakube/linux.nix
 create mode 100755 pkgs/by-name/ap/aptakube/update.sh

diff --git a/pkgs/by-name/ap/aptakube/darwin.nix b/pkgs/by-name/ap/aptakube/darwin.nix
deleted file mode 100644
index 0ce9e3b29047..000000000000
--- a/pkgs/by-name/ap/aptakube/darwin.nix
+++ /dev/null
@@ -1,36 +0,0 @@
-{
-  stdenvNoCC,
-  fetchurl,
-  undmg,
-
-  pname,
-  version,
-  meta,
-}:
-stdenvNoCC.mkDerivation {
-  inherit
-    pname
-    version
-    meta
-    ;
-
-  src = fetchurl {
-    url = "https://github.com/aptakube/aptakube/releases/download/${version}/Aptakube_${version}_universal.dmg";
-    sha256 = "89828e1ac030f9532ba24afdd91d357280b32fcc475830b6667d5066e7a576ac";
-  };
-
-  nativeBuildInputs = [ undmg ];
-
-  unpackPhase = ''
-    runHook preUnpack
-    undmg $src
-    runHook postUnpack
-  '';
-
-  installPhase = ''
-    runHook preInstall
-    mkdir -p $out/Applications
-    cp -r Aptakube.app $out/Applications/Aptakube.app
-    runHook postInstall
-  '';
-}
diff --git a/pkgs/by-name/ap/aptakube/linux.nix b/pkgs/by-name/ap/aptakube/linux.nix
deleted file mode 100644
index 52f0f164a813..000000000000
--- a/pkgs/by-name/ap/aptakube/linux.nix
+++ /dev/null
@@ -1,43 +0,0 @@
-{
-  stdenvNoCC,
-  fetchurl,
-  dpkg,
-  autoPatchelfHook,
-  webkitgtk_4_1,
-
-  pname,
-  version,
-  meta,
-}:
-stdenvNoCC.mkDerivation {
-  inherit
-    pname
-    version
-    meta
-    ;
-
-  src = fetchurl {
-    url = "https://github.com/aptakube/aptakube/releases/download/${version}/aptakube_${version}_amd64.deb";
-    sha256 = "9660c87da400dad1451f685defff774c6f5af9b3f713ad1cbd48284e965457dd";
-  };
-
-  nativeBuildInputs = [
-    autoPatchelfHook
-    dpkg
-  ];
-
-  buildInputs = [ webkitgtk_4_1 ];
-
-  unpackPhase = ''
-    runHook preUnpack
-    dpkg -X $src .
-    runHook postUnpack
-  '';
-
-  installPhase = ''
-    runHook preInstall
-    mkdir -p $out
-    cp -r usr/share usr/bin $out
-    runHook postInstall
-  '';
-}
diff --git a/pkgs/by-name/ap/aptakube/package.nix b/pkgs/by-name/ap/aptakube/package.nix
index be0b76fd852c..792507ac2a29 100644
--- a/pkgs/by-name/ap/aptakube/package.nix
+++ b/pkgs/by-name/ap/aptakube/package.nix
@@ -1,33 +1,137 @@
 {
   lib,
-  stdenv,
-  callPackage,
+  stdenvNoCC,
+  fetchurl,
+
+  autoPatchelfHook,
+  dpkg,
+  makeBinaryWrapper,
+  undmg,
+  wrapGAppsHook3,
+
+  glib-networking,
+  webkitgtk_4_1,
+
+  kubectl,
+  kubernetes-helm,
+  extraPath ? [ ],
 }:
-let
-  pname = "aptakube";
-  version = "1.13.0";
-  meta = {
-    homepage = "https://aptakube.com/";
-    description = "Modern, lightweight and multi-cluster Kubernetes GUI";
-    license = lib.licenses.unfree;
-    maintainers = [ lib.maintainers.juliamertz ];
-    platforms = lib.platforms.darwin ++ [ "x86_64-linux" ];
-    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
-  };
-in
-if stdenv.hostPlatform.isDarwin then
-  callPackage ./darwin.nix {
-    inherit
-      pname
-      version
-      meta
-      ;
-  }
-else
-  callPackage ./linux.nix {
-    inherit
-      pname
-      version
-      meta
-      ;
+
+stdenvNoCC.mkDerivation (
+  finalAttrs:
+  let
+    sources = {
+      aarch64-darwin = {
+        name = "Aptakube_${finalAttrs.version}_universal.dmg";
+        hash = "sha256-JWDwsvqZnEQc6Ne+aC2WbdMaEO20f8AEK7SlC3lEzUk=";
+      };
+      x86_64-linux = {
+        name = "aptakube_${finalAttrs.version}_amd64.deb";
+        hash = "sha256-JooC/fwy1zaIU2UAmDooejEbBmCChVrJ2rTsn0M8WaI=";
+      };
+    };
+
+    source =
+      sources.${stdenvNoCC.hostPlatform.system}
+        or (throw "aptakube: unsupported system ${stdenvNoCC.hostPlatform.system}");
+
+    runtimePath = extraPath ++ [
+      kubectl
+      kubernetes-helm
+    ];
+  in
+  {
+    pname = "aptakube";
+    version = "1.18.8";
+
+    __structuredAttrs = true;
+    strictDeps = true;
+
+    src = fetchurl {
+      url = "https://github.com/aptakube/aptakube/releases/download/${finalAttrs.version}/${source.name}";
+      inherit (source) hash;
+    };
+
+    sourceRoot = if stdenvNoCC.hostPlatform.isDarwin then "." else "root";
+
+    nativeBuildInputs =
+      lib.optionals stdenvNoCC.hostPlatform.isLinux [
+        autoPatchelfHook
+        dpkg
+        wrapGAppsHook3
+      ]
+      ++ lib.optionals stdenvNoCC.hostPlatform.isDarwin [
+        makeBinaryWrapper
+        undmg
+      ];
+
+    buildInputs = lib.optionals stdenvNoCC.hostPlatform.isLinux [
+      glib-networking
+      webkitgtk_4_1
+    ];
+
+    dontConfigure = true;
+    dontBuild = true;
+
+    installPhase =
+      if stdenvNoCC.hostPlatform.isLinux then
+        ''
+          runHook preInstall
+
+          mkdir -p $out
+          mv usr/bin usr/share $out/
+          substituteInPlace $out/share/applications/aptakube.desktop \
+            --replace-fail 'Name=aptakube' 'Name=Aptakube'
+
+          runHook postInstall
+        ''
+      else
+        ''
+          runHook preInstall
+
+          mkdir -p $out/Applications $out/bin
+          cp -R Aptakube.app $out/Applications/
+          makeWrapper $out/Applications/Aptakube.app/Contents/MacOS/Aptakube \
+            $out/bin/aptakube \
+            --suffix PATH : ${lib.makeBinPath runtimePath}
+
+          runHook postInstall
+        '';
+
+    preFixup = lib.optionalString stdenvNoCC.hostPlatform.isLinux ''
+      gappsWrapperArgs+=(--suffix PATH : ${lib.makeBinPath runtimePath})
+    '';
+
+    passthru = {
+      inherit sources;
+      updateScript = ./update.sh;
+    };
+
+    meta = {
+      description = "Multi-cluster Kubernetes UI";
+      longDescription = ''
+        Aptakube is proprietary software with a 15-day free trial.
+
+        Some operations use `kubectl` or Helm from `PATH`. If they are not in
+        `PATH`, packaged binaries will be used.
+
+        Any kubeconfig exec-auth helpers are loaded from `PATH`. Use `extraPath`
+        to modify `PATH` specifically for this package.
+      '';
+
+      homepage = "https://aptakube.com/";
+      downloadPage = "https://github.com/aptakube/aptakube/releases";
+      changelog = "https://github.com/aptakube/aptakube/releases/tag/${finalAttrs.version}";
+
+      license = lib.licenses.unfree;
+      sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+
+      mainProgram = "aptakube";
+      maintainers = with lib.maintainers; [
+        juliamertz
+        maximsmol
+      ];
+      platforms = builtins.attrNames sources;
+    };
   }
+)
diff --git a/pkgs/by-name/ap/aptakube/update.sh b/pkgs/by-name/ap/aptakube/update.sh
new file mode 100755
index 000000000000..44429f007d3a
--- /dev/null
+++ b/pkgs/by-name/ap/aptakube/update.sh
@@ -0,0 +1,108 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p common-updater-scripts curl jq nix
+# shellcheck shell=bash
+
+set \
+  -o errexit \
+  -o pipefail \
+  -o nounset \
+  -o errtrace
+
+shopt -s \
+  inherit_errexit \
+  shift_verbose
+
+curl_args=(
+  --fail
+  --location
+  --silent
+  --show-error
+)
+
+if [[ -n "${GITHUB_TOKEN:-}" ]]; then
+  curl_args+=(--user ":${GITHUB_TOKEN}")
+fi
+
+release="$(
+  curl \
+    "${curl_args[@]}" \
+    https://api.github.com/repos/aptakube/aptakube/releases/latest
+)"
+version="$(
+  jq \
+    --exit-status \
+    --raw-output \
+    '.tag_name | select(type == "string")' \
+    <<<"${release}"
+)"
+
+get_hash() {
+  local name="$1"
+  local digest
+
+  digest="$(
+    jq \
+      --arg name "${name}" \
+      --exit-status \
+      --raw-output \
+      '.assets[] | select(.name == $name) | .digest | select(type == "string" and startswith("sha256:"))' \
+      <<<"${release}"
+  )"
+
+  nix hash convert \
+    --hash-algo sha256 \
+    --to sri \
+    "${digest#sha256:}"
+}
+
+get_url() {
+  local system="$1"
+
+  nix-instantiate \
+    --argstr system "${system}" \
+    --argstr version "${version}" \
+    --eval \
+    --expr '
+      { system, version }:
+      let
+        package = (import ./. { inherit system; }).aptakube.overrideAttrs (_: {
+          inherit version;
+          __intentionallyOverridingVersion = true;
+        });
+      in
+      package.src.url
+    ' \
+    --raw
+}
+
+cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../../../.."
+printf 'Updating aptakube to %s\n' "${version}"
+
+platforms="$(
+  nix-instantiate \
+    --eval \
+    --json \
+    --strict \
+    --attr aptakube.meta.platforms
+)"
+systems="$(
+  jq \
+    --exit-status \
+    --raw-output \
+    '.[] | select(type == "string")' \
+    <<<"${platforms}"
+)"
+
+while IFS= read -r system; do
+  url="$(get_url "${system}")"
+  name="${url##*/}"
+  hash="$(get_hash "${name}")"
+
+  update-source-version \
+    aptakube \
+    "${version}" \
+    "${hash}" \
+    --ignore-same-hash \
+    --ignore-same-version \
+    --system="${system}"
+done <<<"${systems}"
