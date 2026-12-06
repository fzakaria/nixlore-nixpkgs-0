From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 49/53] techmino: regenerate libcoldclear's Cargo.lock in updateScript
Date: Sun, 06 Dec 2026 03:38:03 +0000
Message-ID: <598188.patch.e8a16aa589eb@nixpkgs.nixlore.dev>
In-Reply-To: <598188@nixpkgs.nixlore.dev>
References: <598188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598188/commits/e8a16aa589eb8ddbd465e8eed9cbe7c89f8aa3db
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libcoldclear is built from ccloader's source, which has no Cargo.lock,
but the update script never regenerated the vendored lockfile. It also
only updated ccloader if nix-update printed "Packages updated", which it
never does, so ccloader was not updated at all.

Always update ccloader, and when its version changed, regenerate
libcoldclear's lockfile. libcoldclear's postPatch rewrites the manifests,
so nix-update --generate-lockfile (which runs on the unpatched source)
would produce the wrong lockfile: generate it from the patched source
instead. The script grew too large to inline, so move it to update.sh.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/te/techmino/package.nix |  8 +------
 pkgs/by-name/te/techmino/update.sh   | 36 ++++++++++++++++++++++++++++
 2 files changed, 37 insertions(+), 7 deletions(-)
 create mode 100755 pkgs/by-name/te/techmino/update.sh

diff --git a/pkgs/by-name/te/techmino/package.nix b/pkgs/by-name/te/techmino/package.nix
index 85cd1cf96f70..d8fa0f3cb585 100644
--- a/pkgs/by-name/te/techmino/package.nix
+++ b/pkgs/by-name/te/techmino/package.nix
@@ -8,8 +8,6 @@
   copyDesktopItems,
   love,
   luajit,
-  writeShellScript,
-  nix-update,
   libcoldclear ? callPackage ./libcoldclear.nix { inherit ccloader; },
   ccloader ? callPackage ./ccloader.nix { inherit libcoldclear luajit; },
 }:
@@ -66,11 +64,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru = {
     inherit ccloader libcoldclear;
-    updateScript = writeShellScript "update-script.sh" ''
-      if ${lib.getExe nix-update} techmino | grep "Packages updated"; then
-        ${lib.getExe nix-update} techmino.ccloader
-      fi
-    '';
+    updateScript = ./update.sh;
   };
 
   meta = {
diff --git a/pkgs/by-name/te/techmino/update.sh b/pkgs/by-name/te/techmino/update.sh
new file mode 100755
index 000000000000..754f2f4c22c2
--- /dev/null
+++ b/pkgs/by-name/te/techmino/update.sh
@@ -0,0 +1,36 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p cargo nix nix-update
+# shellcheck shell=bash
+
+set -euo pipefail
+
+nix-update techmino
+
+old_version="$(nix-instantiate --eval --raw -A techmino.ccloader.version)"
+nix-update techmino.ccloader
+if [[ "$old_version" == "$(nix-instantiate --eval --raw -A techmino.ccloader.version)" ]]; then
+  exit 0
+fi
+
+# Upstream does not ship a Cargo.lock for libcoldclear, and its postPatch
+# rewrites the manifests (it drops the workspace and uses a local pcf). So
+# `nix-update --generate-lockfile`, which works on the unpatched source,
+# cannot be used: generate the lockfile from the patched source instead.
+# shellcheck disable=SC2016 # a Nix expression, not shell
+src=$(nix-build --no-out-link -E '
+  (import ./. { }).techmino.libcoldclear.overrideAttrs (old: {
+    cargoDeps = null;
+    cargoVendorDir = ".";
+    postPatch = old.postPatch + "\ncd ..\ncp -r . $out\nexit 0\n";
+    outputs = [ "out" ];
+    separateDebugInfo = false;
+  })
+')
+
+tmp=$(mktemp -d)
+trap 'rm -rf -- "$tmp"' EXIT
+
+cp -r --no-preserve=mode "$src/." "$tmp"
+rm -f "$tmp/c-api/Cargo.lock"
+cargo generate-lockfile --manifest-path "$tmp/c-api/Cargo.toml"
+cp "$tmp/c-api/Cargo.lock" pkgs/by-name/te/techmino/Cargo.lock
