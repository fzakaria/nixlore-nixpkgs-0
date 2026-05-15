From: "Katja Ramona Sophie Kwast (zaphyra)" <git@zaphyra.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] gomuks-web: rename to gomuks
Date: Fri, 15 May 2026 12:36:58 +0000
Message-ID: <520426.patch.a7d7bbbfbb66@nixpkgs.nixlore.dev>
In-Reply-To: <520426@nixpkgs.nixlore.dev>
References: <520426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520426/commits/a7d7bbbfbb6655e0117803c224f3fea860753c39
X-GitHub-Login: katjakwast
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gomuks-web/package.nix | 88 --------------------------
 pkgs/by-name/go/gomuks-web/update.sh   | 20 ------
 pkgs/by-name/go/gomuks/package.nix     | 84 ++++++++++++++++++++++++
 pkgs/by-name/go/gomuks/update.sh       | 20 ++++++
 4 files changed, 104 insertions(+), 108 deletions(-)
 delete mode 100644 pkgs/by-name/go/gomuks-web/package.nix
 delete mode 100755 pkgs/by-name/go/gomuks-web/update.sh
 create mode 100644 pkgs/by-name/go/gomuks/package.nix
 create mode 100755 pkgs/by-name/go/gomuks/update.sh

diff --git a/pkgs/by-name/go/gomuks-web/package.nix b/pkgs/by-name/go/gomuks-web/package.nix
deleted file mode 100644
index a7f9e63aee4f..000000000000
--- a/pkgs/by-name/go/gomuks-web/package.nix
+++ /dev/null
@@ -1,88 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  fetchNpmDeps,
-  buildGoModule,
-  nodejs,
-  npmHooks,
-  pkg-config,
-  libheif,
-}:
-
-buildGoModule (finalAttrs: {
-  pname = "gomuks-web";
-  version = "26.04";
-
-  src = fetchFromGitHub {
-    owner = "gomuks";
-    repo = "gomuks";
-    tag = "v0.${lib.replaceStrings [ "." ] [ "" ] finalAttrs.version}.0";
-    hash = "sha256-IysL++H3ncAU1xqNWKy2Z9RKkF1hriVmIDdQu0SkDbQ=";
-  };
-
-  proxyVendor = true;
-  vendorHash = "sha256-Ev6nmmOzLPjXp8XYj+7MRPElfGAv8fUcXJ5fXP8LCvs=";
-
-  nativeBuildInputs = [
-    nodejs
-    npmHooks.npmConfigHook
-    pkg-config
-  ];
-
-  buildInputs = [
-    libheif
-  ];
-
-  env = {
-    npmRoot = "web";
-    npmDeps = fetchNpmDeps {
-      src = "${finalAttrs.src}/web";
-      hash = "sha256-NeQzz2+Vdi1OtVN7ZF8I33nFCO7OpccD1AjpPl7tML4=";
-    };
-  };
-
-  postPatch = ''
-    substituteInPlace ./web/build-wasm.sh \
-      --replace-fail 'go.mau.fi/gomuks/version.Tag=$(git describe --exact-match --tags 2>/dev/null)' "go.mau.fi/gomuks/version.Tag=${finalAttrs.src.tag}" \
-      --replace-fail 'go.mau.fi/gomuks/version.Commit=$(git rev-parse HEAD)' "go.mau.fi/gomuks/version.Commit=unknown"
-  '';
-
-  doCheck = false;
-
-  tags = [
-    "goolm"
-    "libheif"
-  ];
-
-  ldflags = [
-    "-X 'go.mau.fi/gomuks/version.Tag=${finalAttrs.src.tag}'"
-    "-X 'go.mau.fi/gomuks/version.Commit=unknown'"
-    "-X \"go.mau.fi/gomuks/version.BuildTime=$(date -Iseconds)\""
-    "-X \"maunium.net/go/mautrix.GoModVersion=$(cat go.mod | grep 'maunium.net/go/mautrix ' | head -n1 | awk '{ print $2 })\""
-  ];
-
-  subPackages = [
-    "cmd/gomuks"
-    "cmd/gomuks-terminal"
-    "cmd/archivemuks"
-  ];
-
-  preBuild = ''
-    CGO_ENABLED=0 go generate ./web
-  '';
-
-  postInstall = ''
-    mv $out/bin/gomuks $out/bin/gomuks-web
-  '';
-
-  passthru.updateScript = ./update.sh;
-
-  meta = {
-    mainProgram = "gomuks-web";
-    description = "Matrix client written in Go";
-    homepage = "https://github.com/tulir/gomuks";
-    license = lib.licenses.agpl3Only;
-    maintainers = [ lib.maintainers.zaphyra ];
-    platforms = lib.platforms.unix;
-  };
-})
diff --git a/pkgs/by-name/go/gomuks-web/update.sh b/pkgs/by-name/go/gomuks-web/update.sh
deleted file mode 100755
index 20495a10f2fe..000000000000
--- a/pkgs/by-name/go/gomuks-web/update.sh
+++ /dev/null
@@ -1,20 +0,0 @@
-#!/usr/bin/env nix-shell
-#!nix-shell -i bash -p curl jq nix-update
-
-set -euo pipefail
-
-# Fetch latest release infor
-RELEASE=$(curl -sSL https://api.github.com/repos/tulir/gomuks/releases/latest | jq -r .name)
-
-if [ -z "$RELEASE" ]; then
-    echo "Failed to fetch latest release"
-    exit 1
-fi
-
-# Strip leading v from version
-VERSION="${RELEASE#v}"
-
-# Debug
-echo "Release ${RELEASE} -> Version ${VERSION}"
-
-nix-update --build --commit --version "${VERSION}" gomuks-web
diff --git a/pkgs/by-name/go/gomuks/package.nix b/pkgs/by-name/go/gomuks/package.nix
new file mode 100644
index 000000000000..7bbf5d41b49d
--- /dev/null
+++ b/pkgs/by-name/go/gomuks/package.nix
@@ -0,0 +1,84 @@
+{
+  lib,
+  fetchFromGitHub,
+  fetchNpmDeps,
+  buildGoModule,
+  nodejs,
+  npmHooks,
+  pkg-config,
+  libheif,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "gomuks";
+  version = "26.04";
+
+  src = fetchFromGitHub {
+    owner = "gomuks";
+    repo = "gomuks";
+    tag = "v0.${lib.replaceStrings [ "." ] [ "" ] finalAttrs.version}.0";
+    hash = "sha256-IysL++H3ncAU1xqNWKy2Z9RKkF1hriVmIDdQu0SkDbQ=";
+  };
+
+  proxyVendor = true;
+  vendorHash = "sha256-Ev6nmmOzLPjXp8XYj+7MRPElfGAv8fUcXJ5fXP8LCvs=";
+
+  nativeBuildInputs = [
+    nodejs
+    npmHooks.npmConfigHook
+    pkg-config
+  ];
+
+  buildInputs = [
+    libheif
+  ];
+
+  env = {
+    npmRoot = "web";
+    npmDeps = fetchNpmDeps {
+      src = "${finalAttrs.src}/web";
+      hash = "sha256-NeQzz2+Vdi1OtVN7ZF8I33nFCO7OpccD1AjpPl7tML4=";
+    };
+  };
+
+  postPatch = ''
+    substituteInPlace ./web/build-wasm.sh \
+      --replace-fail 'go.mau.fi/gomuks/version.Tag=$(git describe --exact-match --tags 2>/dev/null)' "go.mau.fi/gomuks/version.Tag=${finalAttrs.src.tag}" \
+      --replace-fail 'go.mau.fi/gomuks/version.Commit=$(git rev-parse HEAD)' "go.mau.fi/gomuks/version.Commit=unknown"
+  '';
+
+  doCheck = false;
+
+  tags = [
+    "goolm"
+    "libheif"
+  ];
+
+  ldflags = [
+    "-X 'go.mau.fi/gomuks/version.Tag=${finalAttrs.src.tag}'"
+    "-X 'go.mau.fi/gomuks/version.Commit=unknown'"
+    "-X \"go.mau.fi/gomuks/version.BuildTime=$(date -Iseconds)\""
+    "-X \"maunium.net/go/mautrix.GoModVersion=$(cat go.mod | grep 'maunium.net/go/mautrix ' | head -n1 | awk '{ print $2 })\""
+  ];
+
+  subPackages = [
+    "cmd/gomuks"
+    "cmd/gomuks-terminal"
+    "cmd/archivemuks"
+  ];
+
+  preBuild = ''
+    CGO_ENABLED=0 go generate ./web
+  '';
+
+  passthru.updateScript = ./update.sh;
+
+  meta = {
+    mainProgram = "gomuks-web";
+    description = "Matrix client written in Go";
+    homepage = "https://github.com/tulir/gomuks";
+    license = lib.licenses.agpl3Only;
+    maintainers = [ lib.maintainers.zaphyra ];
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/by-name/go/gomuks/update.sh b/pkgs/by-name/go/gomuks/update.sh
new file mode 100755
index 000000000000..20495a10f2fe
--- /dev/null
+++ b/pkgs/by-name/go/gomuks/update.sh
@@ -0,0 +1,20 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl jq nix-update
+
+set -euo pipefail
+
+# Fetch latest release infor
+RELEASE=$(curl -sSL https://api.github.com/repos/tulir/gomuks/releases/latest | jq -r .name)
+
+if [ -z "$RELEASE" ]; then
+    echo "Failed to fetch latest release"
+    exit 1
+fi
+
+# Strip leading v from version
+VERSION="${RELEASE#v}"
+
+# Debug
+echo "Release ${RELEASE} -> Version ${VERSION}"
+
+nix-update --build --commit --version "${VERSION}" gomuks-web
