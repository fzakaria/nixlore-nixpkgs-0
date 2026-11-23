From: =?utf-8?q?Rolf_Schr=C3=B6der?= <rolf.schroeder@limbus-medtec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] corretto: add update script
Date: Mon, 23 Nov 2026 15:44:35 +0000
Message-ID: <592162.patch.54eba31972cb@nixpkgs.nixlore.dev>
In-Reply-To: <592162@nixpkgs.nixlore.dev>
References: <592162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592162/commits/54eba31972cbb9140c3b6c74e55643ec5c763c0f
X-GitHub-Login: rollf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/corretto/mk-corretto.nix        |  4 +++
 pkgs/development/compilers/corretto/update.sh | 25 +++++++++++++++++++
 2 files changed, 29 insertions(+)
 create mode 100755 pkgs/development/compilers/corretto/update.sh

diff --git a/pkgs/development/compilers/corretto/mk-corretto.nix b/pkgs/development/compilers/corretto/mk-corretto.nix
index 24a00afbbcbf..d1c8fb729a89 100644
--- a/pkgs/development/compilers/corretto/mk-corretto.nix
+++ b/pkgs/development/compilers/corretto/mk-corretto.nix
@@ -192,6 +192,10 @@ jdk.overrideAttrs (
       in
       oldAttrs.passthru
       // {
+        updateScript = [
+          ./update.sh
+          sourceFile
+        ];
         tests = {
           version = testers.testVersion { package = pkg; };
           vendor = runCommand "${pname}-vendor" { nativeBuildInputs = [ pkg ]; } ''
diff --git a/pkgs/development/compilers/corretto/update.sh b/pkgs/development/compilers/corretto/update.sh
new file mode 100755
index 000000000000..754d2e3629f2
--- /dev/null
+++ b/pkgs/development/compilers/corretto/update.sh
@@ -0,0 +1,25 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p git jq nix
+
+set -euo pipefail
+
+source_file=$1
+owner=$(jq --raw-output '.owner' "$source_file")
+repo=$(jq --raw-output '.repo' "$source_file")
+
+# Corretto tags look like "17.0.21.1.2"; others (e.g. "ga-release") are skipped.
+tag=$(git ls-remote --tags --refs "https://github.com/$owner/$repo" |
+  sed --quiet 's|.*\trefs/tags/\([0-9.]*\)$|\1|p' |
+  sort --version-sort |
+  tail -n 1)
+
+if [[ "refs/tags/$tag" == "$(jq --raw-output '.rev' "$source_file")" ]]; then
+  exit 0
+fi
+
+hash=$(nix --extra-experimental-features nix-command store prefetch-file --json --unpack --name source \
+  "https://github.com/$owner/$repo/archive/refs/tags/$tag.tar.gz" |
+  jq --raw-output '.hash')
+
+jq --arg rev "refs/tags/$tag" --arg hash "$hash" '.rev = $rev | .hash = $hash' "$source_file" >"$source_file.tmp"
+mv "$source_file.tmp" "$source_file"
