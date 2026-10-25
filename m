From: "Parker Rowe" <parker@prowe.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] immich-public-proxy: 3.4.0 -> 4.1.2
Date: Sun, 25 Oct 2026 22:29:59 +0000
Message-ID: <579003.patch.c26be08e14b1@nixpkgs.nixlore.dev>
In-Reply-To: <579003@nixpkgs.nixlore.dev>
References: <579003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579003/commits/c26be08e14b1638ff7b2836503ce4ea76318c294
X-GitHub-Login: parkuman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/alangrainger/immich-public-proxy/releases/tag/v4.1.2

Upstream is now an npm workspace (shared/, app/, upload-app/) with a
single package-lock.json at the root, so build from the repo root and
install the whole workspace. The package now provides a second program,
immich-public-proxy-upload, for the optional visitor upload service.
IPP 4 also requires Immich 3.0.0 or newer.
---
 .../manual/release-notes/rl-2611.section.md   |  3 ++
 .../im/immich-public-proxy/package.nix        | 47 +++++++++++++------
 2 files changed, 35 insertions(+), 15 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 9f2d75ed67d1..dd631b24b187 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -223,6 +223,9 @@
     a stale flag now stops the instance with `failed to parse flags`
     ([upstream #2670](https://github.com/EasyTier/EasyTier/issues/2670)).
 
+- `immich-public-proxy` has been updated to 4.x, which requires Immich 3.0.0 or newer and no longer reads some old config keys.
+  Check [`services.immich-public-proxy.settings`](#opt-services.immich-public-proxy.settings) against the [upstream upgrade notes](https://docs.ipp.nz/upgrading#upgrading-to-4-0).
+
 - `services.music-assistant` no longer ships the service API credentials that upstream bundles
   only in its official release builds. Providers that rely on them (`spotify`, `qobuz`,
   `apple_music`, `theaudiodb`, `fanarttv`) no longer work out of the box. Register your own
diff --git a/pkgs/by-name/im/immich-public-proxy/package.nix b/pkgs/by-name/im/immich-public-proxy/package.nix
index b4747e8ae198..b62d87e61b83 100644
--- a/pkgs/by-name/im/immich-public-proxy/package.nix
+++ b/pkgs/by-name/im/immich-public-proxy/package.nix
@@ -2,34 +2,48 @@
   lib,
   buildNpmPackage,
   fetchFromGitHub,
+  makeWrapper,
   nix-update-script,
   nixosTests,
   nodejs,
 }:
 buildNpmPackage rec {
   pname = "immich-public-proxy";
-  version = "3.4.0";
+  version = "4.1.2";
   src = fetchFromGitHub {
     owner = "alangrainger";
     repo = "immich-public-proxy";
     tag = "v${version}";
-    hash = "sha256-8L0HXz0W9vRNOb2HyOupEqBs6pjICFU5KfP4zUh1KdA=";
+    hash = "sha256-MJ5VoBHXM5Mxch4nVaFk0B8/SNjkXf8oXQgnRwscc4E=";
   };
 
-  sourceRoot = "${src.name}/app";
+  npmDepsHash = "sha256-oKS034t7X0kJhVSRSUNyJRo3NDjjqP/LUm7rHl+6oSo=";
 
-  npmDepsHash = "sha256-ca6TSION7l++NWbUheXQM/5kgVU3xA/gu4ZmXZCW8WA=";
+  nativeBuildInputs = [ makeWrapper ];
 
-  # patch in absolute nix store paths so the process doesn't need to cwd in $out
-  postPatch = ''
-    substituteInPlace src/index.ts --replace-fail \
-      "const app = express()" \
-      "const app = express()
-    // Set the views path to the nix output
-    app.set('views', '$out/lib/node_modules/immich-public-proxy/views')" \
-    --replace-fail \
-      "static('public'" \
-      "static('$out/lib/node_modules/immich-public-proxy/public'"
+  # The repo is an npm workspace (shared/, app/, upload-app/). The default install
+  # phase packs a single package, but both programs need the whole workspace.
+  dontNpmInstall = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    npm prune --omit=dev --no-audit --no-fund
+
+    mkdir -p $out/lib/ipp
+    cp -r package.json node_modules shared app upload-app $out/lib/ipp/
+
+    # Both programs serve ./public relative to the working directory
+    makeWrapper ${lib.getExe nodejs} $out/bin/immich-public-proxy \
+      --chdir $out/lib/ipp/app \
+      --add-flags $out/lib/ipp/app/dist/index.js \
+      --set NODE_ENV production
+    makeWrapper ${lib.getExe nodejs} $out/bin/immich-public-proxy-upload \
+      --chdir $out/lib/ipp/upload-app \
+      --add-flags $out/lib/ipp/upload-app/dist/index.js \
+      --set NODE_ENV production
+
+    runHook postInstall
   '';
 
   passthru = {
@@ -44,7 +58,10 @@ buildNpmPackage rec {
     description = "Share your Immich photos and albums in a safe way without exposing your Immich instance to the public";
     homepage = "https://github.com/alangrainger/immich-public-proxy";
     license = lib.licenses.agpl3Only;
-    maintainers = with lib.maintainers; [ jaculabilis ];
+    maintainers = with lib.maintainers; [
+      jaculabilis
+      parkuman
+    ];
     inherit (nodejs.meta) platforms;
     mainProgram = "immich-public-proxy";
   };
