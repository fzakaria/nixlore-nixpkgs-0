From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] linode-cli: migrate to by-name
Date: Tue, 10 Feb 2026 01:55:56 +0000
Message-ID: <488924.patch.c9c86d8b64bc@nixpkgs.nixlore.dev>
In-Reply-To: <488924@nixpkgs.nixlore.dev>
References: <488924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488924/commits/c9c86d8b64bc2e1b22d9d45ca3bf92a6ccaa8974
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/linode-cli/package.nix        | 87 +++++++++++++++++
 .../li/linode-cli/remove-update-check.patch   | 13 +++
 pkgs/by-name/li/linode-cli/update.sh          | 30 ++++++
 .../virtualization/linode-cli/default.nix     | 96 -------------------
 .../linode-cli/remove-update-check.patch      | 13 ---
 .../tools/virtualization/linode-cli/update.sh | 30 ------
 pkgs/top-level/all-packages.nix               |  2 -
 7 files changed, 130 insertions(+), 141 deletions(-)
 create mode 100644 pkgs/by-name/li/linode-cli/package.nix
 create mode 100644 pkgs/by-name/li/linode-cli/remove-update-check.patch
 create mode 100755 pkgs/by-name/li/linode-cli/update.sh
 delete mode 100644 pkgs/tools/virtualization/linode-cli/default.nix
 delete mode 100644 pkgs/tools/virtualization/linode-cli/remove-update-check.patch
 delete mode 100755 pkgs/tools/virtualization/linode-cli/update.sh

diff --git a/pkgs/by-name/li/linode-cli/package.nix b/pkgs/by-name/li/linode-cli/package.nix
new file mode 100644
index 000000000000..6f1a01b9bb3f
--- /dev/null
+++ b/pkgs/by-name/li/linode-cli/package.nix
@@ -0,0 +1,87 @@
+{
+  stdenv,
+  fetchPypi,
+  fetchurl,
+  installShellFiles,
+  lib,
+  python3Packages,
+}:
+
+let
+  hash = "sha256-QQxadKVEIh1PvD8FdYgJ/U1iyWdy6FvO+LUELQ70KKw=";
+  # specVersion taken from: https://www.linode.com/docs/api/openapi.yaml at `info.version`.
+  specVersion = "4.176.0";
+  specHash = "sha256-P1E8Ga5ckrsw/CX0kxFef5fe8/p/pDCLuleX9wR5l48=";
+  spec = fetchurl {
+    url = "https://raw.githubusercontent.com/linode/linode-api-docs/v${specVersion}/openapi.yaml";
+    hash = specHash;
+  };
+
+in
+
+python3Packages.buildPythonApplication rec {
+  pname = "linode-cli";
+  version = "5.56.2";
+  pyproject = true;
+
+  src = fetchPypi {
+    pname = "linode_cli";
+    inherit version;
+    hash = hash;
+  };
+
+  patches = [ ./remove-update-check.patch ];
+
+  # remove need for git history
+  prePatch = ''
+    substituteInPlace setup.py \
+      --replace "version = get_version()" "version='${version}',"
+  '';
+
+  postConfigure = ''
+    python3 -m linodecli bake ${spec} --skip-config
+    cp data-3 linodecli/
+    echo "${version}" > baked_version
+  '';
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  propagatedBuildInputs = [
+    python3Packages.colorclass
+    python3Packages.linode-metadata
+    python3Packages.pyyaml
+    python3Packages.requests
+    python3Packages.setuptools
+    python3Packages.terminaltables
+    python3Packages.rich
+    python3Packages.openapi3
+    python3Packages.packaging
+  ];
+
+  doInstallCheck = true;
+  installCheckPhase = ''
+    $out/bin/linode-cli --skip-config --version | grep ${version} > /dev/null
+  '';
+
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    for shell in bash fish; do
+      installShellCompletion --cmd linode-cli \
+        --$shell <($out/bin/linode-cli --skip-config completion $shell)
+      done
+  '';
+
+  passthru.updateScript = ./update.sh;
+
+  meta = {
+    description = "Linode Command Line Interface";
+    changelog = "https://github.com/linode/linode-cli/releases/tag/v${version}";
+    downloadPage = "https://pypi.org/project/linode-cli";
+    homepage = "https://github.com/linode/linode-cli";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [
+      ryantm
+      techknowlogick
+    ];
+    mainProgram = "linode-cli";
+  };
+}
diff --git a/pkgs/by-name/li/linode-cli/remove-update-check.patch b/pkgs/by-name/li/linode-cli/remove-update-check.patch
new file mode 100644
index 000000000000..f26b30edf72d
--- /dev/null
+++ b/pkgs/by-name/li/linode-cli/remove-update-check.patch
@@ -0,0 +1,13 @@
+diff --git a/linodecli/api_request.py b/linodecli/api_request.py
+index 4273aa6..3ada5c2 100644
+--- a/linodecli/api_request.py
++++ b/linodecli/api_request.py
+@@ -305,7 +305,7 @@ def _attempt_warn_old_version(ctx, result):
+                 file=sys.stderr,
+             )
+
+-    if api_version_higher:
++    if False:
+         # check to see if there is, in fact, a version to upgrade to.  If not, don't
+         # suggest an upgrade (since there's no package anyway)
+         new_version_exists = False
\ No newline at end of file
diff --git a/pkgs/by-name/li/linode-cli/update.sh b/pkgs/by-name/li/linode-cli/update.sh
new file mode 100755
index 000000000000..8bd0bfe8602e
--- /dev/null
+++ b/pkgs/by-name/li/linode-cli/update.sh
@@ -0,0 +1,30 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl gnugrep gnused jq yq-go
+
+set -x -eu -o pipefail
+
+cd $(dirname "${BASH_SOURCE[0]}")
+
+SPEC_VERSION=$(curl -s https://www.linode.com/docs/api/openapi.yaml | yq eval '.info.version' -)
+
+SPEC_SHA256=$(nix-prefetch-url --quiet https://raw.githubusercontent.com/linode/linode-api-docs/v${SPEC_VERSION}/openapi.yaml)
+
+VERSION=$(curl -s ${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} \
+    -H "Accept: application/vnd.github.v3+json" \
+    "https://api.github.com/repos/linode/linode-cli/tags" \
+    | jq 'map(.name)' \
+    | grep '"' \
+    | sed 's/[ ",(^v)]//g' \
+    | grep -v -e rc -e list \
+    | cut -d '"' -f4 | sort -rV | head -n 1)
+
+SHA256=$(nix-prefetch-url --quiet --unpack https://github.com/linode/linode-cli/archive/refs/tags/v${VERSION}.tar.gz)
+
+setKV () {
+    sed -i "s|$1 = \".*\"|$1 = \"${2:-}\"|" ./default.nix
+}
+
+setKV specVersion ${SPEC_VERSION}
+setKV specHash ${SPEC_SHA256}
+setKV version ${VERSION}
+setKV hash ${SHA256}
diff --git a/pkgs/tools/virtualization/linode-cli/default.nix b/pkgs/tools/virtualization/linode-cli/default.nix
deleted file mode 100644
index 831e8dbf2440..000000000000
--- a/pkgs/tools/virtualization/linode-cli/default.nix
+++ /dev/null
@@ -1,96 +0,0 @@
-{
-  stdenv,
-  buildPythonApplication,
-  colorclass,
-  fetchPypi,
-  fetchurl,
-  installShellFiles,
-  lib,
-  linode-metadata,
-  openapi3,
-  packaging,
-  pyyaml,
-  requests,
-  rich,
-  setuptools,
-  terminaltables,
-}:
-
-let
-  hash = "sha256-QQxadKVEIh1PvD8FdYgJ/U1iyWdy6FvO+LUELQ70KKw=";
-  # specVersion taken from: https://www.linode.com/docs/api/openapi.yaml at `info.version`.
-  specVersion = "4.176.0";
-  specHash = "sha256-P1E8Ga5ckrsw/CX0kxFef5fe8/p/pDCLuleX9wR5l48=";
-  spec = fetchurl {
-    url = "https://raw.githubusercontent.com/linode/linode-api-docs/v${specVersion}/openapi.yaml";
-    hash = specHash;
-  };
-
-in
-
-buildPythonApplication rec {
-  pname = "linode-cli";
-  version = "5.56.2";
-  pyproject = true;
-
-  src = fetchPypi {
-    pname = "linode_cli";
-    inherit version;
-    hash = hash;
-  };
-
-  patches = [ ./remove-update-check.patch ];
-
-  # remove need for git history
-  prePatch = ''
-    substituteInPlace setup.py \
-      --replace "version = get_version()" "version='${version}',"
-  '';
-
-  postConfigure = ''
-    python3 -m linodecli bake ${spec} --skip-config
-    cp data-3 linodecli/
-    echo "${version}" > baked_version
-  '';
-
-  nativeBuildInputs = [ installShellFiles ];
-
-  propagatedBuildInputs = [
-    colorclass
-    linode-metadata
-    pyyaml
-    requests
-    setuptools
-    terminaltables
-    rich
-    openapi3
-    packaging
-  ];
-
-  doInstallCheck = true;
-  installCheckPhase = ''
-    $out/bin/linode-cli --skip-config --version | grep ${version} > /dev/null
-  '';
-
-  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
-    for shell in bash fish; do
-      installShellCompletion --cmd linode-cli \
-        --$shell <($out/bin/linode-cli --skip-config completion $shell)
-      done
-  '';
-
-  passthru.updateScript = ./update.sh;
-
-  meta = {
-    description = "Linode Command Line Interface";
-    changelog = "https://github.com/linode/linode-cli/releases/tag/v${version}";
-    downloadPage = "https://pypi.org/project/linode-cli";
-    homepage = "https://github.com/linode/linode-cli";
-    license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [
-      ryantm
-      techknowlogick
-    ];
-    mainProgram = "linode-cli";
-  };
-}
diff --git a/pkgs/tools/virtualization/linode-cli/remove-update-check.patch b/pkgs/tools/virtualization/linode-cli/remove-update-check.patch
deleted file mode 100644
index f26b30edf72d..000000000000
--- a/pkgs/tools/virtualization/linode-cli/remove-update-check.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/linodecli/api_request.py b/linodecli/api_request.py
-index 4273aa6..3ada5c2 100644
---- a/linodecli/api_request.py
-+++ b/linodecli/api_request.py
-@@ -305,7 +305,7 @@ def _attempt_warn_old_version(ctx, result):
-                 file=sys.stderr,
-             )
-
--    if api_version_higher:
-+    if False:
-         # check to see if there is, in fact, a version to upgrade to.  If not, don't
-         # suggest an upgrade (since there's no package anyway)
-         new_version_exists = False
\ No newline at end of file
diff --git a/pkgs/tools/virtualization/linode-cli/update.sh b/pkgs/tools/virtualization/linode-cli/update.sh
deleted file mode 100755
index 8bd0bfe8602e..000000000000
--- a/pkgs/tools/virtualization/linode-cli/update.sh
+++ /dev/null
@@ -1,30 +0,0 @@
-#!/usr/bin/env nix-shell
-#!nix-shell -i bash -p curl gnugrep gnused jq yq-go
-
-set -x -eu -o pipefail
-
-cd $(dirname "${BASH_SOURCE[0]}")
-
-SPEC_VERSION=$(curl -s https://www.linode.com/docs/api/openapi.yaml | yq eval '.info.version' -)
-
-SPEC_SHA256=$(nix-prefetch-url --quiet https://raw.githubusercontent.com/linode/linode-api-docs/v${SPEC_VERSION}/openapi.yaml)
-
-VERSION=$(curl -s ${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} \
-    -H "Accept: application/vnd.github.v3+json" \
-    "https://api.github.com/repos/linode/linode-cli/tags" \
-    | jq 'map(.name)' \
-    | grep '"' \
-    | sed 's/[ ",(^v)]//g' \
-    | grep -v -e rc -e list \
-    | cut -d '"' -f4 | sort -rV | head -n 1)
-
-SHA256=$(nix-prefetch-url --quiet --unpack https://github.com/linode/linode-cli/archive/refs/tags/v${VERSION}.tar.gz)
-
-setKV () {
-    sed -i "s|$1 = \".*\"|$1 = \"${2:-}\"|" ./default.nix
-}
-
-setKV specVersion ${SPEC_VERSION}
-setKV specHash ${SPEC_SHA256}
-setKV version ${VERSION}
-setKV hash ${SHA256}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4579e14b233f..beb49b3822c4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12869,8 +12869,6 @@ with pkgs;
 
   chrome-token-signing = libsForQt5.callPackage ../tools/security/chrome-token-signing { };
 
-  linode-cli = python3Packages.callPackage ../tools/virtualization/linode-cli { };
-
   phonetisaurus = callPackage ../development/libraries/phonetisaurus {
     # https://github.com/AdolfVonKleist/Phonetisaurus/issues/70
     openfst = openfst.overrideAttrs rec {
