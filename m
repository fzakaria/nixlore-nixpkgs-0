From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] radicle-artifact: init at 0.18.0
Date: Mon, 31 Aug 2026 06:23:05 +0000
Message-ID: <558257.patch.4ea315705b0a@nixpkgs.nixlore.dev>
In-Reply-To: <558257@nixpkgs.nixlore.dev>
References: <558257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558257/commits/4ea315705b0a0fc4da3c6f549cb91aea70849d62
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 467c03cbe2f4548ed770fa36aff8427594c46e78)
---
 pkgs/by-name/ra/radicle-artifact/package.nix | 46 ++++++++++++++++++++
 pkgs/by-name/ra/radicle-artifact/update.sh   |  5 +++
 2 files changed, 51 insertions(+)
 create mode 100644 pkgs/by-name/ra/radicle-artifact/package.nix
 create mode 100755 pkgs/by-name/ra/radicle-artifact/update.sh

diff --git a/pkgs/by-name/ra/radicle-artifact/package.nix b/pkgs/by-name/ra/radicle-artifact/package.nix
new file mode 100644
index 000000000000..13dba2d963f4
--- /dev/null
+++ b/pkgs/by-name/ra/radicle-artifact/package.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromRadicle,
+  stdenv,
+  gitMinimal,
+  versionCheckHook,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "radicle-artifact";
+  version = "0.18.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromRadicle {
+    seed = "radicle.norman.life";
+    repo = "z4VYyJ9KuwMNkXGQnmKuGPGKw3inv";
+    tag = "releases/${finalAttrs.version}";
+    hash = "sha256-KMu0d8+Nu7wJcaJWFzQXN7nfp+Z6np84JQL8RKbWkIQ=";
+  };
+
+  cargoHash = "sha256-MRUeVIl9ZNNTs2T7/uKIyLm0KBgsXHYTI19uXOFWypk=";
+
+  nativeCheckInputs = [ gitMinimal ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  # tests segfault on darwin
+  doCheck = !stdenv.hostPlatform.isDarwin;
+
+  passthru.updateScript = ./update.sh;
+
+  meta = {
+    description = "Secure artifact distribution for Radicle";
+    homepage = "https://radicle.network/nodes/radicle.norman.life/rad:z4VYyJ9KuwMNkXGQnmKuGPGKw3inv";
+    changelog = "https://radicle.network/nodes/radicle.norman.life/rad:z4VYyJ9KuwMNkXGQnmKuGPGKw3inv/tree/CHANGELOG.md";
+    license = [
+      lib.licenses.mit
+      lib.licenses.asl20
+    ];
+    teams = [ lib.teams.radicle ];
+    mainProgram = "rad-artifact";
+  };
+})
diff --git a/pkgs/by-name/ra/radicle-artifact/update.sh b/pkgs/by-name/ra/radicle-artifact/update.sh
new file mode 100755
index 000000000000..e9b3d5cd10a4
--- /dev/null
+++ b/pkgs/by-name/ra/radicle-artifact/update.sh
@@ -0,0 +1,5 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p coreutils gnugrep common-updater-scripts nix-update
+
+version=$(list-git-tags | grep -oP '^releases/\K\d+\.\d+\.\d+$' | sort -rV | head -1)
+nix-update --version="$version" radicle-artifact
