From: "HHR2020" <76608828+HHR2020@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] typ2docx: init at 0.8.0
Date: Tue, 02 Dec 2025 14:46:00 +0000
Message-ID: <467150.patch.6c006d397dc2@nixpkgs.nixlore.dev>
In-Reply-To: <467150@nixpkgs.nixlore.dev>
References: <467150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467150/commits/6c006d397dc250c46dd633718a519a0d23f976f5
X-GitHub-Login: HHR2020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: dotlambda <github@dotlambda.de>
---
 pkgs/by-name/ty/typ2docx/package.nix | 88 ++++++++++++++++++++++++++++
 pkgs/by-name/ty/typ2docx/update.sh   | 17 ++++++
 2 files changed, 105 insertions(+)
 create mode 100644 pkgs/by-name/ty/typ2docx/package.nix
 create mode 100755 pkgs/by-name/ty/typ2docx/update.sh

diff --git a/pkgs/by-name/ty/typ2docx/package.nix b/pkgs/by-name/ty/typ2docx/package.nix
new file mode 100644
index 000000000000..6ce59f42b672
--- /dev/null
+++ b/pkgs/by-name/ty/typ2docx/package.nix
@@ -0,0 +1,88 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  fetchurl,
+  rustPlatform,
+
+  pkg-config,
+  openssl,
+
+  pandoc,
+}:
+python3Packages.buildPythonApplication rec {
+  pname = "typ2docx";
+  version = "0.8.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "sghng";
+    repo = "typ2docx";
+    tag = "v${version}";
+    hash = "sha256-8Jb13qiS+dpyfJS4m2T6STzORs1VzRKwC8GGgEwiVtU=";
+  };
+
+  lockFile = fetchurl {
+    url = "https://github.com/sghng/typ2docx/releases/download/v${version}/Cargo.lock";
+    hash = "sha256-irWv7+uqNyyq42JVLSy9WQz78ynYVsYuQ8fk5nardWw=";
+  };
+
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit
+      pname
+      version
+      src
+      postPatch
+      ;
+    hash = "sha256-Gvdj9izGCem0A3Cy7RBzNzJ57lxk5GRP8I2C2T6RsbY=";
+  };
+
+  postPatch = ''
+    ln -s ${lockFile} Cargo.lock
+  '';
+
+  nativeBuildInputs = [
+    rustPlatform.cargoSetupHook
+    rustPlatform.maturinBuildHook
+    pkg-config
+  ];
+
+  build-system = with python3Packages; [
+    uv-build
+  ];
+
+  dependencies = with python3Packages; [
+    pdf2docx
+    pdfservices-sdk
+    pypdf
+    rich
+    saxonche
+    typer
+  ];
+
+  buildInputs = [
+    openssl
+  ];
+
+  makeWrapperArgs = [
+    "--prefix"
+    "PATH"
+    ":"
+    "${lib.makeBinPath [ pandoc ]}"
+    "--prefix"
+    "PYTHONPATH"
+    ":"
+    "$PYTHONPATH"
+  ];
+
+  passthru.updateScript = ./update.sh;
+
+  meta = {
+    description = "Convert Math-Rich Typst Project to Microsoft Word Format";
+    homepage = "https://github.com/sghng/typ2docx";
+    changelog = "https://github.com/sghng/typ2docx/blob/${src.tag}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ hhr2020 ];
+    mainProgram = "typ2docx";
+  };
+}
diff --git a/pkgs/by-name/ty/typ2docx/update.sh b/pkgs/by-name/ty/typ2docx/update.sh
new file mode 100755
index 000000000000..59e165d7a738
--- /dev/null
+++ b/pkgs/by-name/ty/typ2docx/update.sh
@@ -0,0 +1,17 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p common-updater-scripts nix-update jq gnused
+
+set -eou pipefail
+
+currentVersion=$(nix eval --raw -f . typ2docx.version)
+latestVersion=$(curl --fail --silent ${GITHUB_TOKEN:+-H "Authorization: Bearer $GITHUB_TOKEN"} https://api.github.com/repos/sghng/typ2docx/releases/latest | jq --raw-output .tag_name | sed 's/^v//')
+echo "latest  version: $latestVersion"
+echo "current version: $currentVersion"
+
+if [[ "$latestVersion" == "$currentVersion" ]]; then
+  echo "package is up-to-date"
+  exit 0
+fi
+
+update-source-version typ2docx $latestVersion --source-key=lockFile --ignore-same-version
+nix-update typ2docx --version skip
