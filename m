From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rad-key: init at 0.1.1
Date: Mon, 18 May 2026 22:49:28 +0000
Message-ID: <521748.patch.874aea6fcfd9@nixpkgs.nixlore.dev>
In-Reply-To: <521748@nixpkgs.nixlore.dev>
References: <521748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521748/commits/874aea6fcfd9fdbf196cdb4a548e6b914e1ee3f7
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/rad-key/package.nix | 34 +++++++++++++++++++++++++++++
 pkgs/by-name/ra/rad-key/update.sh   |  5 +++++
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/ra/rad-key/package.nix
 create mode 100755 pkgs/by-name/ra/rad-key/update.sh

diff --git a/pkgs/by-name/ra/rad-key/package.nix b/pkgs/by-name/ra/rad-key/package.nix
new file mode 100644
index 000000000000..7062fd24d08f
--- /dev/null
+++ b/pkgs/by-name/ra/rad-key/package.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromRadicle,
+  versionCheckHook,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "rad-key";
+  version = "0.1.1";
+  __structuredAttrs = true;
+
+  src = fetchFromRadicle {
+    seed = "radicle.defelo.de";
+    repo = "zFF3JpT1VrrsDYogDPtVZMHw6P4x";
+    tag = "releases/${finalAttrs.version}";
+    hash = "sha256-0lPVkgBHfIG4fF/JuEnRznnHR9VaX91UBjmHqoFj2rk=";
+  };
+
+  cargoHash = "sha256-W/4h+hvsmydZim4HrylLWADINRcwP8cOgoBtPbuSxKY=";
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = ./update.sh;
+
+  meta = {
+    description = "Convert between Radicle identities and public SSH keys";
+    homepage = "https://radicle.defelo.de/nodes/radicle.defelo.de/rad:zFF3JpT1VrrsDYogDPtVZMHw6P4x";
+    license = lib.licenses.mit;
+    teams = [ lib.teams.radicle ];
+    mainProgram = "rad-key";
+  };
+})
diff --git a/pkgs/by-name/ra/rad-key/update.sh b/pkgs/by-name/ra/rad-key/update.sh
new file mode 100755
index 000000000000..ea473a62bec4
--- /dev/null
+++ b/pkgs/by-name/ra/rad-key/update.sh
@@ -0,0 +1,5 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p coreutils gnugrep common-updater-scripts nix-update
+
+version=$(list-git-tags | grep -oP '^releases/\K\d+\.\d+\.\d+$' | sort -rV | head -1)
+nix-update --version="$version" rad-key
