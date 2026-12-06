From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 53/53] aflplusplus: add updateScript
Date: Sun, 06 Dec 2026 03:38:07 +0000
Message-ID: <598188.patch.5571d984f9cd@nixpkgs.nixlore.dev>
In-Reply-To: <598188@nixpkgs.nixlore.dev>
References: <598188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598188/commits/5571d984f9cd0a6b73e670d2bc795b8099ecd2fc
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Plain nix-update only updates the hash of the default source. With Nyx
support, the source includes submodules and has a separate hash, and
libnyx, which is built from one of the submodules, has a vendored
Cargo.lock because upstream does not ship one.

Add an update script that updates the Nyx source hash as well and
regenerates libnyx's lockfile.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/tools/security/aflplusplus/default.nix |  1 +
 pkgs/tools/security/aflplusplus/update.sh   | 26 +++++++++++++++++++++
 2 files changed, 27 insertions(+)
 create mode 100755 pkgs/tools/security/aflplusplus/update.sh

diff --git a/pkgs/tools/security/aflplusplus/default.nix b/pkgs/tools/security/aflplusplus/default.nix
index 26c394b75fed..0bf2612b6c1d 100644
--- a/pkgs/tools/security/aflplusplus/default.nix
+++ b/pkgs/tools/security/aflplusplus/default.nix
@@ -242,6 +242,7 @@ let
         qemu-nyx
         ;
       qemu = aflplusplus-qemu;
+      updateScript = ./update.sh;
     };
 
     meta = {
diff --git a/pkgs/tools/security/aflplusplus/update.sh b/pkgs/tools/security/aflplusplus/update.sh
new file mode 100755
index 000000000000..1d483c4170bc
--- /dev/null
+++ b/pkgs/tools/security/aflplusplus/update.sh
@@ -0,0 +1,26 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p nix nix-update
+# shellcheck shell=bash
+
+set -euo pipefail
+
+old_version="$(nix-instantiate --eval --raw -A aflplusplus.version)"
+nix-update aflplusplus
+if [[ "$old_version" == "$(nix-instantiate --eval --raw -A aflplusplus.version)" ]]; then
+  exit 0
+fi
+
+# With Nyx support the source includes submodules, so it has its own hash.
+# libnyx is built from one of them, and has no Cargo.lock upstream.
+nyx="$(mktemp --suffix=.nix)"
+trap 'rm -f -- "$nyx"' EXIT
+cat >"$nyx" <<NIX
+{ ... }:
+{
+  aflplusplus = (import $PWD { }).aflplusplus.override { withNyx = true; };
+}
+NIX
+
+nix-update --file "$nyx" --version=skip aflplusplus
+nix-update --file "$nyx" --version=skip --generate-lockfile \
+  --lockfile-metadata-path nyx_mode/libnyx/libnyx aflplusplus.libnyx
