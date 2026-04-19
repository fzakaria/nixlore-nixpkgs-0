From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] prettier: Update Yarn hash as part of package update
Date: Sun, 19 Apr 2026 16:24:12 +0000
Message-ID: <511482.patch.99f345cae542@nixpkgs.nixlore.dev>
In-Reply-To: <511482@nixpkgs.nixlore.dev>
References: <511482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511482/commits/99f345cae54264743c754eb8c648d0a05dd8cbf5
X-GitHub-Login: S0AndS0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise it can't build.
---
 pkgs/by-name/pr/prettier/package.nix | 3 ++-
 pkgs/by-name/pr/prettier/update.sh   | 3 +++
 2 files changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/pr/prettier/package.nix b/pkgs/by-name/pr/prettier/package.nix
index 66a29f0c2660..46fd67e432be 100644
--- a/pkgs/by-name/pr/prettier/package.nix
+++ b/pkgs/by-name/pr/prettier/package.nix
@@ -68,6 +68,7 @@ let
         pathAbsoluteNaive -> ${pathAbsoluteNaive}
         pathAbsoluteFallback -> ${pathAbsoluteFallback}
       '' throw "${plugin.pname}: does not provide parse-able entry point";
+  yarnHash = "sha256-dpxzbtWyXsHS6tH6DJ9OqSsUSc+YqYeAPJYb95Qy5wQ=";
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "prettier";
@@ -84,7 +85,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   offlineCache = yarn-berry.fetchYarnBerryDeps {
     inherit (finalAttrs) src missingHashes;
-    hash = "sha256-dpxzbtWyXsHS6tH6DJ9OqSsUSc+YqYeAPJYb95Qy5wQ=";
+    hash = yarnHash;
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/pr/prettier/update.sh b/pkgs/by-name/pr/prettier/update.sh
index 623a5a8f0d63..3013d3f75bea 100755
--- a/pkgs/by-name/pr/prettier/update.sh
+++ b/pkgs/by-name/pr/prettier/update.sh
@@ -45,4 +45,7 @@ update-source-version "${package}" "${latest_version}"
 echo "Update yarn offline cache hash…"
 nix-build --attr "${package}.src"
 yarn-berry-fetcher missing-hashes result/yarn.lock >"${package_dir}/missing-hashes.json"
+yarn_hash="$(yarn-berry-fetcher prefetch result/yarn.lock "${package_dir}/missing-hashes.json")"
 rm -f "${package_dir}/package.json"
+
+sed --in-place --expression='s/yarnHash = ".*"/yarnHash = "'${yarn_hash}'"/' "${package_dir}/package.nix"
