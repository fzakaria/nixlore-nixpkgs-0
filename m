From: "Aaron" <niceboy@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kotonoha: 0.2.1 -> 0.2.3
Date: Mon, 07 Sep 2026 23:36:53 +0000
Message-ID: <561087.patch.28c8f70e12cd@nixpkgs.nixlore.dev>
In-Reply-To: <561087@nixpkgs.nixlore.dev>
References: <561087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561087/commits/28c8f70e12cd50819d1698ff0ca45198d91c3848
X-GitHub-Login: 27Aaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Move version and source hash into hashes.json and add an update script.

https://github.com/locez/kotonoha/releases/tag/v0.2.3

Assisted-by: OpenAI Codex (GPT-6)
---
 pkgs/by-name/ko/kotonoha/hashes.json |  4 +++
 pkgs/by-name/ko/kotonoha/package.nix |  9 +++++--
 pkgs/by-name/ko/kotonoha/update.sh   | 37 ++++++++++++++++++++++++++++
 3 files changed, 48 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/ko/kotonoha/hashes.json
 create mode 100755 pkgs/by-name/ko/kotonoha/update.sh

diff --git a/pkgs/by-name/ko/kotonoha/hashes.json b/pkgs/by-name/ko/kotonoha/hashes.json
new file mode 100644
index 000000000000..fe61780833c3
--- /dev/null
+++ b/pkgs/by-name/ko/kotonoha/hashes.json
@@ -0,0 +1,4 @@
+{
+  "version": "0.2.3",
+  "hash": "sha256-17NDzRpLFV1P31Uk0DouhV5i9HdMoCQhsH4vD3MZJYc="
+}
diff --git a/pkgs/by-name/ko/kotonoha/package.nix b/pkgs/by-name/ko/kotonoha/package.nix
index 3229209899aa..e864d8c4d6d9 100644
--- a/pkgs/by-name/ko/kotonoha/package.nix
+++ b/pkgs/by-name/ko/kotonoha/package.nix
@@ -12,9 +12,12 @@
   wayland-scanner,
 }:
 
+let
+  versionData = lib.importJSON ./hashes.json;
+in
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "kotonoha";
-  version = "0.2.1";
+  inherit (versionData) version;
   pyproject = true;
   __structuredAttrs = true;
 
@@ -22,7 +25,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     owner = "locez";
     repo = "kotonoha";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-vym24/K7K4vVFzGnNTCasLkZirsqLRuMNe+vtlDglPQ=";
+    inherit (versionData) hash;
   };
 
   build-system = [ python3Packages.scikit-build-core ];
@@ -96,6 +99,8 @@ python3Packages.buildPythonApplication (finalAttrs: {
     runHook postInstallCheck
   '';
 
+  passthru.updateScript = ./update.sh;
+
   meta = {
     description = "Linux desktop lyrics overlay for MPRIS players";
     homepage = "https://github.com/locez/kotonoha";
diff --git a/pkgs/by-name/ko/kotonoha/update.sh b/pkgs/by-name/ko/kotonoha/update.sh
new file mode 100755
index 000000000000..1e57939184ad
--- /dev/null
+++ b/pkgs/by-name/ko/kotonoha/update.sh
@@ -0,0 +1,37 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p bash coreutils curl jq nix
+# shellcheck shell=bash
+
+set -euo pipefail
+
+readonly owner="locez"
+readonly repo="kotonoha"
+package_dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
+readonly package_dir
+readonly hashes_file="${package_dir}/hashes.json"
+
+current_version="$(jq --raw-output '.version' "${hashes_file}")"
+latest_tag="$(curl --fail --silent --show-error --location \
+  -H 'Accept: application/vnd.github+json' \
+  "https://api.github.com/repos/${owner}/${repo}/releases/latest" |
+  jq --exit-status --raw-output '.tag_name | select(type == "string" and length > 0)')"
+latest_version="${latest_tag#v}"
+
+latest_version_ordered="$(printf '%s\n' "${current_version}" "${latest_version}" | sort --version-sort | tail --lines=1)"
+if [[ "${latest_version}" == "${current_version}" || "${latest_version_ordered}" != "${latest_version}" ]]; then
+  echo "Already up to date (${current_version})"
+  exit 0
+fi
+
+source_hash="$(nix-prefetch-url --unpack \
+  "https://github.com/${owner}/${repo}/archive/refs/tags/${latest_tag}.tar.gz")"
+source_hash="$(nix --extra-experimental-features nix-command hash to-sri --type sha256 "${source_hash}")"
+
+temporary_file="$(mktemp "${hashes_file}.XXXXXX")"
+trap 'rm --force "${temporary_file}"' EXIT
+jq --arg version "${latest_version}" --arg hash "${source_hash}" \
+  '.version = $version | .hash = $hash' "${hashes_file}" >"${temporary_file}"
+chmod 644 "${temporary_file}"
+mv "${temporary_file}" "${hashes_file}"
+
+echo "Updated ${repo} from ${current_version} to ${latest_version}"
