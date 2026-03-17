From: "Chris Portela" <chris@chrisportela.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openclaw: fix update script for insecure package
Date: Tue, 17 Mar 2026 21:41:39 +0000
Message-ID: <500841.patch.1694229b5446@nixpkgs.nixlore.dev>
In-Reply-To: <500841@nixpkgs.nixlore.dev>
References: <500841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500841/commits/1694229b544628c832b8b8f9408d798a0701f165
X-GitHub-Login: chrisportela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openclaw/package.nix | 3 +--
 pkgs/by-name/op/openclaw/update.sh   | 8 ++++++++
 2 files changed, 9 insertions(+), 2 deletions(-)
 create mode 100755 pkgs/by-name/op/openclaw/update.sh

diff --git a/pkgs/by-name/op/openclaw/package.nix b/pkgs/by-name/op/openclaw/package.nix
index db326603938d..2dabb1d8b445 100644
--- a/pkgs/by-name/op/openclaw/package.nix
+++ b/pkgs/by-name/op/openclaw/package.nix
@@ -8,7 +8,6 @@
   nodejs_22,
   makeWrapper,
   versionCheckHook,
-  nix-update-script,
   rolldown,
   version ? "2026.3.12",
 }:
@@ -85,7 +84,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
 
-  passthru.updateScript = nix-update-script { };
+  passthru.updateScript = ./update.sh;
 
   meta = {
     description = "Self-hosted, open-source AI assistant/agent";
diff --git a/pkgs/by-name/op/openclaw/update.sh b/pkgs/by-name/op/openclaw/update.sh
new file mode 100755
index 000000000000..8075ad23540a
--- /dev/null
+++ b/pkgs/by-name/op/openclaw/update.sh
@@ -0,0 +1,8 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -I nixpkgs=./. -i bash -p nix-update
+#shellcheck shell=bash
+
+set -euo pipefail
+
+export NIXPKGS_ALLOW_INSECURE=1 # package has knownVulnerabilities
+nix-update "$UPDATE_NIX_ATTR_PATH"
