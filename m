From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] radicle-job: init at 0.3.0
Date: Sat, 11 Oct 2025 19:30:18 +0000
Message-ID: <451097.patch.64108afa7ad5@nixpkgs.nixlore.dev>
In-Reply-To: <451097@nixpkgs.nixlore.dev>
References: <451097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451097/commits/64108afa7ad5f16e9d0f3b5653b730deba9136b2
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 96c041100901a7760d2c2d037adea101aa09c68e)
---
 pkgs/by-name/ra/radicle-job/package.nix | 56 +++++++++++++++++++++++++
 pkgs/by-name/ra/radicle-job/update.sh   |  5 +++
 2 files changed, 61 insertions(+)
 create mode 100644 pkgs/by-name/ra/radicle-job/package.nix
 create mode 100755 pkgs/by-name/ra/radicle-job/update.sh

diff --git a/pkgs/by-name/ra/radicle-job/package.nix b/pkgs/by-name/ra/radicle-job/package.nix
new file mode 100644
index 000000000000..e479ae276bc0
--- /dev/null
+++ b/pkgs/by-name/ra/radicle-job/package.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromRadicle,
+  fetchRadiclePatch,
+  radicle-node,
+  gitMinimal,
+  versionCheckHook,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "radicle-job";
+  version = "0.3.0";
+
+  src = fetchFromRadicle {
+    seed = "iris.radicle.xyz";
+    repo = "z2UcCU1LgMshWvXj6hXSDDrwB8q8M";
+    tag = "releases/v${finalAttrs.version}";
+    hash = "sha256-6UrkKyIdSM5lSYNF/A3xIf3FGiM2pB/5s7F49jtn0KE=";
+  };
+
+  patches = [
+    # https://app.radicle.xyz/nodes/rosa.radicle.xyz/rad:z2UcCU1LgMshWvXj6hXSDDrwB8q8M/patches/dac4fef89d07fe609dd5d3d75ea57f76f1cca3dc
+    (fetchRadiclePatch {
+      inherit (finalAttrs.src) seed repo;
+      revision = "dac4fef89d07fe609dd5d3d75ea57f76f1cca3dc";
+      hash = "sha256-oFUkiBIqAa/DWqlTZw0LzHbgK/uhWik8qbRcGcGpkDY=";
+    })
+  ];
+
+  cargoHash = "sha256-5GjLqs4ol7lUE96KwtE7W3lxL9H/A/0yDpiMDiLQDeY=";
+
+  nativeCheckInputs = [
+    radicle-node
+    gitMinimal
+  ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgram = "${placeholder "out"}/bin/rad-job";
+  versionCheckProgramArg = "--version";
+  doInstallCheck = true;
+
+  passthru.updateScript = ./update.sh;
+
+  meta = {
+    description = "Create, update, and query Radicle Job Collaborative Objects";
+    homepage = "https://app.radicle.xyz/nodes/iris.radicle.xyz/rad:z2UcCU1LgMshWvXj6hXSDDrwB8q8M";
+    changelog = "https://app.radicle.xyz/nodes/iris.radicle.xyz/rad:z2UcCU1LgMshWvXj6hXSDDrwB8q8M/tree/CHANGELOG.md";
+    license = with lib.licenses; [
+      mit
+      asl20
+    ];
+    maintainers = with lib.maintainers; [ defelo ];
+    mainProgram = "rad-job";
+  };
+})
diff --git a/pkgs/by-name/ra/radicle-job/update.sh b/pkgs/by-name/ra/radicle-job/update.sh
new file mode 100755
index 000000000000..ee4d674ef0cc
--- /dev/null
+++ b/pkgs/by-name/ra/radicle-job/update.sh
@@ -0,0 +1,5 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p coreutils gnugrep common-updater-scripts nix-update
+
+version=$(list-git-tags | grep -oP '^releases/v\K\d+\.\d+\.\d+$' | sort -rV | head -1)
+nix-update --version="$version" radicle-job
