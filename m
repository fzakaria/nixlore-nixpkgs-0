From: "Alexander Ratajczak" <a4blue@hotmail.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] stash: 0.29.1 -> 0.31.1
Date: Wed, 15 Apr 2026 11:32:55 +0000
Message-ID: <510274.patch.b476aa4791f8@nixpkgs.nixlore.dev>
In-Reply-To: <510274@nixpkgs.nixlore.dev>
References: <510274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510274/commits/b476aa4791f813eed9f0a4e1db48599b6ddd46fa
X-GitHub-Login: a4blue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stash/package.nix  | 197 ++++++++++++++---------------
 pkgs/by-name/st/stash/update.py    |  82 ------------
 pkgs/by-name/st/stash/update.sh    |  36 ++++++
 pkgs/by-name/st/stash/version.json |   7 -
 4 files changed, 132 insertions(+), 190 deletions(-)
 delete mode 100755 pkgs/by-name/st/stash/update.py
 create mode 100755 pkgs/by-name/st/stash/update.sh
 delete mode 100644 pkgs/by-name/st/stash/version.json

diff --git a/pkgs/by-name/st/stash/package.nix b/pkgs/by-name/st/stash/package.nix
index a612634d693c..b0313ee085d4 100644
--- a/pkgs/by-name/st/stash/package.nix
+++ b/pkgs/by-name/st/stash/package.nix
@@ -1,137 +1,132 @@
 {
   buildGoModule,
   fetchFromGitHub,
-  fetchYarnDeps,
+  fetchPnpmDeps,
   lib,
   nixosTests,
   nodejs,
-  stash,
-  stdenv,
+  pnpm_10,
+  pnpmConfigHook,
+  stdenvNoCC,
   testers,
-  yarnBuildHook,
-  yarnConfigHook,
 }:
-let
-  inherit (lib.importJSON ./version.json)
-    gitHash
-    srcHash
-    vendorHash
-    version
-    yarnHash
-    ;
-
+buildGoModule (finalAttrs: {
   pname = "stash";
-in
-buildGoModule (
-  finalAttrs:
-  let
-    frontend = stdenv.mkDerivation (final: {
+  version = "0.31.1";
+  appDate = "2026-04-13 01:48:00";
+  gitHash = "4de2351e";
+
+  src = fetchFromGitHub {
+    owner = "stashapp";
+    repo = "stash";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-YGWf2aJaVn2kdICkFhvaoPq0OW+jHF8IgLLf8/duqIo=";
+  };
+
+  vendorHash = "sha256-fqnbOB3ZbU2i8op/wfyt7lEpEOEAtTdgiHbDfbd6qtQ=";
+
+  ldflags = [
+    "-s"
+    "-X 'github.com/stashapp/stash/internal/build.buildstamp=${finalAttrs.appDate}'"
+    "-X 'github.com/stashapp/stash/internal/build.githash=${finalAttrs.gitHash}'"
+    "-X 'github.com/stashapp/stash/internal/build.version=${finalAttrs.src.tag}'"
+    "-X 'github.com/stashapp/stash/internal/build.officialBuild=false'"
+  ];
+
+  tags = [
+    "sqlite_stat4"
+    "sqlite_math_functions"
+  ];
+
+  subPackages = [ "cmd/stash" ];
+
+  postConfigure = ''
+    cp -a ${finalAttrs.passthru.frontend} ui/v2.5/build
+    # `go mod tidy` requires internet access and does nothing
+    echo "skip_mod_tidy: true" >> gqlgen.yml
+    go generate ./cmd/stash
+  '';
+
+  passthru = {
+    frontend = stdenvNoCC.mkDerivation (finalAttrs': {
       pname = "${finalAttrs.pname}-ui";
-      inherit (finalAttrs) version gitHash;
-      src = "${finalAttrs.src}/ui/v2.5";
-
-      yarnOfflineCache = fetchYarnDeps {
-        yarnLock = "${final.src}/yarn.lock";
-        hash = finalAttrs.yarnHash;
+      inherit (finalAttrs)
+        version
+        appDate
+        gitHash
+        src
+        ;
+      sourceRoot = "${finalAttrs'.src.name}/ui/v2.5";
+
+      pnpmDeps = fetchPnpmDeps {
+        inherit (finalAttrs')
+          pname
+          version
+          src
+          sourceRoot
+          ;
+        pnpm = pnpm_10;
+        fetcherVersion = 4;
+        hash = "sha256-YWZBvUsJH0tt5YOzynNRNtL3ag1j6eDEJzuQNETqIWQ=";
       };
 
       nativeBuildInputs = [
-        yarnConfigHook
-        yarnBuildHook
-        # Needed for executing package.json scripts
         nodejs
+        pnpmConfigHook
+        pnpm_10
       ];
 
       postPatch = ''
         substituteInPlace codegen.ts \
-          --replace-fail "../../graphql/" "${finalAttrs.src}/graphql/"
+          --replace-fail "../../graphql/" "${finalAttrs'.src}/graphql/"
       '';
 
       buildPhase = ''
         runHook preBuild
 
-        export HOME=$(mktemp -d)
-        export VITE_APP_DATE='1970-01-01 00:00:00'
-        export VITE_APP_GITHASH=${finalAttrs.gitHash}
-        export VITE_APP_STASH_VERSION=v${finalAttrs.version}
+        export VITE_APP_DATE='${finalAttrs'.appDate}'
+        export VITE_APP_GITHASH=${finalAttrs'.gitHash}
+        export VITE_APP_STASH_VERSION=${finalAttrs'.src.tag}
         export VITE_APP_NOLEGACY=true
 
-        yarn --offline run gqlgen
-        yarn --offline build
+        pnpm run gqlgen
+        pnpm run build
+
+        runHook postBuild
+      '';
+
+      installPhase = ''
+        runHook preInstall
 
         mv build $out
 
-        runHook postBuild
+        runHook postInstall
       '';
 
-      dontInstall = true;
       dontFixup = true;
     });
-  in
-  {
-    inherit
-      pname
-      version
-      gitHash
-      yarnHash
-      vendorHash
-      ;
-
-    src = fetchFromGitHub {
-      owner = "stashapp";
-      repo = "stash";
-      tag = "v${finalAttrs.version}";
-      hash = srcHash;
-    };
-
-    ldflags = [
-      "-s"
-      "-w"
-      "-X 'github.com/stashapp/stash/internal/build.buildstamp=1970-01-01 00:00:00'"
-      "-X 'github.com/stashapp/stash/internal/build.githash=${finalAttrs.gitHash}'"
-      "-X 'github.com/stashapp/stash/internal/build.version=v${finalAttrs.version}'"
-      "-X 'github.com/stashapp/stash/internal/build.officialBuild=false'"
-    ];
-    tags = [
-      "sqlite_stat4"
-      "sqlite_math_functions"
-    ];
 
-    subPackages = [ "cmd/stash" ];
-
-    postPatch = ''
-      cp -a ${frontend} ui/v2.5/build
-    '';
-
-    preBuild = ''
-      # `go mod tidy` requires internet access and does nothing
-      echo "skip_mod_tidy: true" >> gqlgen.yml
-      # remove `-trimpath` fron `GOFLAGS` because `gqlgen` does not work with it
-      GOFLAGS="''${GOFLAGS/-trimpath/}" go generate ./cmd/stash
-    '';
-
-    passthru = {
-      inherit frontend;
-      updateScript = ./update.py;
-      tests = {
-        inherit (nixosTests) stash;
-        version = testers.testVersion {
-          package = stash;
-          version = "v${finalAttrs.version} (${finalAttrs.gitHash}) - Unofficial Build - 1970-01-01 00:00:00";
-        };
+    tests = {
+      inherit (nixosTests) stash;
+      version = testers.testVersion {
+        package = finalAttrs.finalPackage;
+        version = "${finalAttrs.src.tag} (${finalAttrs.gitHash}) - Unofficial Build - ${finalAttrs.appDate}";
       };
     };
 
-    meta = {
-      mainProgram = "stash";
-      description = "Organizer for your adult videos/images";
-      license = lib.licenses.agpl3Only;
-      homepage = "https://stashapp.cc/";
-      changelog = "https://github.com/stashapp/stash/blob/v${finalAttrs.version}/ui/v2.5/src/docs/en/Changelog/v${lib.versions.major finalAttrs.version}${lib.versions.minor finalAttrs.version}0.md";
-      maintainers = with lib.maintainers; [
-        DrakeTDL
-      ];
-      platforms = lib.platforms.linux ++ lib.platforms.darwin;
-    };
-  }
-)
+    updateScript = ./update.sh;
+  };
+
+  meta = {
+    mainProgram = "stash";
+    description = "Organizer for your adult videos/images";
+    license = lib.licenses.agpl3Only;
+    homepage = "https://stashapp.cc/";
+    changelog = "https://github.com/stashapp/stash/releases/tag/${finalAttrs.src.tag}";
+    maintainers = with lib.maintainers; [
+      DrakeTDL
+      a4blue
+    ];
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+  };
+})
diff --git a/pkgs/by-name/st/stash/update.py b/pkgs/by-name/st/stash/update.py
deleted file mode 100755
index 85747eb654b2..000000000000
--- a/pkgs/by-name/st/stash/update.py
+++ /dev/null
@@ -1,82 +0,0 @@
-#! /usr/bin/env nix-shell
-#! nix-shell -i python3 -p python3 prefetch-yarn-deps nix-prefetch-git nix-prefetch
-
-from pathlib import Path
-from shutil import copyfile
-from urllib.request import Request, urlopen
-import json
-import os
-import subprocess
-
-
-def run_external(args: list[str]):
-    proc = subprocess.run(
-        args,
-        check=True,
-        stdout=subprocess.PIPE,
-    )
-
-    return proc.stdout.strip().decode("utf8")
-
-def get_latest_release_tag():
-    req = Request("https://api.github.com/repos/stashapp/stash/tags?per_page=1")
-
-    if "GITHUB_TOKEN" in os.environ:
-        req.add_header("authorization", f"Bearer {os.environ['GITHUB_TOKEN']}")
-
-    with urlopen(req) as resp:
-        return json.loads(resp.read())[0]
-
-def prefetch_github(rev: str):
-    print(f"Prefetching stashapp/stash({rev})")
-
-    proc = run_external(["nix-prefetch-git", "--no-deepClone", "--rev", rev, f"https://github.com/stashapp/stash"])
-
-    return json.loads(proc)
-
-def prefetch_yarn(lock_file: str):
-    print(f"Prefetching yarn deps")
-
-    hash = run_external(["prefetch-yarn-deps", lock_file])
-
-    return run_external(["nix", "hash", "convert", "--hash-algo", "sha256", hash])
-
-def prefetch_go_modules(src: str, version: str):
-    print(f"Prefetching go modules")
-    expr = fr"""
-        {{ sha256 }}: (buildGoModule {{
-            pname = "stash";
-            src = {src};
-            version = "{version}";
-            vendorHash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
-        }}).goModules.overrideAttrs (_: {{ modSha256 = sha256; }})
-    """
-    return run_external([
-        "nix-prefetch",
-        "--option",
-        "extra-experimental-features",
-        "flakes",
-        expr
-    ])
-
-
-def save_version_json(version: dict[str, str]):
-    print("Writing version.json")
-    with open(Path(__file__).parent / "version.json", 'w') as f:
-        json.dump(version, f, indent=2)
-        f.write("\n")
-
-if __name__ == "__main__":
-    release = get_latest_release_tag()
-
-    src = prefetch_github(release['name'])
-
-    yarn_hash = prefetch_yarn(f"{src['path']}/ui/v2.5/yarn.lock")
-
-    save_version_json({
-        "version": release["name"][1:],
-        "gitHash": release["commit"]["sha"][:8],
-        "srcHash": src["hash"],
-        "yarnHash": yarn_hash,
-        "vendorHash": prefetch_go_modules(src["path"], release["name"][1:])
-    })
diff --git a/pkgs/by-name/st/stash/update.sh b/pkgs/by-name/st/stash/update.sh
new file mode 100755
index 000000000000..aa60b3d85a6f
--- /dev/null
+++ b/pkgs/by-name/st/stash/update.sh
@@ -0,0 +1,36 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p nix-update curl jq
+
+set -euo pipefail
+
+SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" &>/dev/null && pwd)"
+
+curl_github() {
+  local auth=()
+  if [[ -n "${GITHUB_TOKEN:-}" ]]; then
+    auth=(--user ":$GITHUB_TOKEN")
+  fi
+  curl --fail-with-body --location --silent --show-error "${auth[@]}" "$@"
+}
+
+releaseInfo="$(curl_github "https://api.github.com/repos/stashapp/stash/releases/latest")"
+
+releaseTag="$(jq -r '.tag_name' <<< "$releaseInfo")"
+releaseDate="$(jq -r '.published_at' <<< "$releaseInfo")"
+commitInfo="$(curl_github "https://api.github.com/repos/stashapp/stash/commits/$releaseTag")"
+
+appDate="$(date -u -d "$releaseDate" '+%Y-%m-%d %H:%M:%S')"
+version="${releaseTag#v}"
+gitHash="$(jq -r '.sha[0:8]' <<< "$commitInfo")"
+
+sed -E -i \
+  -e "s|^(  appDate = \").*(\";)$|\1$appDate\2|" \
+  -e "s|^(  gitHash = \").*(\";)$|\1$gitHash\2|" \
+  "$SCRIPT_DIR/package.nix"
+
+grep -qxF "  appDate = \"$appDate\";" "$SCRIPT_DIR/package.nix"
+grep -qxF "  gitHash = \"$gitHash\";" "$SCRIPT_DIR/package.nix"
+
+nix-update "${UPDATE_NIX_ATTR_PATH:-stash}" --subpackage frontend --version "$version"
+
+grep -qxF "  version = \"$version\";" "$SCRIPT_DIR/package.nix"
diff --git a/pkgs/by-name/st/stash/version.json b/pkgs/by-name/st/stash/version.json
deleted file mode 100644
index db05c8eee830..000000000000
--- a/pkgs/by-name/st/stash/version.json
+++ /dev/null
@@ -1,7 +0,0 @@
-{
-  "version": "0.29.1",
-  "gitHash": "869cbd49",
-  "srcHash": "sha256-OM2tpa8m4QuUs/HABRt8t/WHNeHWtrbJPZvlKBHcj9Y=",
-  "yarnHash": "sha256-E5JJZa+P83CnNDyhfrMwjC0xoXIV2DfyslQTLard4uE=",
-  "vendorHash": "sha256-1YVtA+kE7QHW/ACr9GPh7P0yQHdmF2NdrQR06ke2idY="
-}
