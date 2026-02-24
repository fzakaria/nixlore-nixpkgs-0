From: "Alexander Ratajczak" <a4blue@hotmail.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stash: 0.29.1 -> 0.30.1
Date: Tue, 24 Feb 2026 10:05:43 +0000
Message-ID: <493613.patch.f6de48245a9e@nixpkgs.nixlore.dev>
In-Reply-To: <493613@nixpkgs.nixlore.dev>
References: <493613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493613/commits/f6de48245a9edaf5e25759e25c28a6eda1274177
X-GitHub-Login: a4blue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stash/package.nix  | 251 +++++++++++++++--------------
 pkgs/by-name/st/stash/update.py    |  82 ----------
 pkgs/by-name/st/stash/version.json |   7 -
 3 files changed, 131 insertions(+), 209 deletions(-)
 delete mode 100755 pkgs/by-name/st/stash/update.py
 delete mode 100644 pkgs/by-name/st/stash/version.json

diff --git a/pkgs/by-name/st/stash/package.nix b/pkgs/by-name/st/stash/package.nix
index e9dcfcf0168a..6840c7c9fc53 100644
--- a/pkgs/by-name/st/stash/package.nix
+++ b/pkgs/by-name/st/stash/package.nix
@@ -1,145 +1,156 @@
 {
   buildGoModule,
   fetchFromGitHub,
-  fetchYarnDeps,
   lib,
   nixosTests,
   nodejs,
   stash,
   stdenv,
   testers,
-  yarnBuildHook,
-  yarnConfigHook,
+  fetchPnpmDeps,
+  pnpm_10,
+  pnpmConfigHook,
+  buildNpmPackage,
 }:
 let
-  inherit (lib.importJSON ./version.json)
-    gitHash
-    srcHash
-    vendorHash
-    version
-    yarnHash
-    ;
+  src = fetchFromGitHub {
+    owner = "stashapp";
+    repo = "stash";
+    tag = "v${version}";
+    hash = srcHash;
+  };
 
   pname = "stash";
-in
-buildGoModule (
-  finalAttrs:
-  let
-    frontend = stdenv.mkDerivation (final: {
-      pname = "${finalAttrs.pname}-ui";
-      inherit (finalAttrs) version gitHash;
-      src = "${finalAttrs.src}/ui/v2.5";
-
-      yarnOfflineCache = fetchYarnDeps {
-        yarnLock = "${final.src}/yarn.lock";
-        hash = finalAttrs.yarnHash;
-      };
-
-      nativeBuildInputs = [
-        yarnConfigHook
-        yarnBuildHook
-        # Needed for executing package.json scripts
-        nodejs
-      ];
-
-      postPatch = ''
-        substituteInPlace codegen.ts \
-          --replace-fail "../../graphql/" "${finalAttrs.src}/graphql/"
-      '';
-
-      buildPhase = ''
-        runHook preBuild
-
-        export HOME=$(mktemp -d)
-        export VITE_APP_DATE='1970-01-01 00:00:00'
-        export VITE_APP_GITHASH=${finalAttrs.gitHash}
-        export VITE_APP_STASH_VERSION=v${finalAttrs.version}
-        export VITE_APP_NOLEGACY=true
-
-        yarn --offline run gqlgen
-        yarn --offline build
-
-        mv build $out
-
-        runHook postBuild
-      '';
-
-      dontInstall = true;
-      dontFixup = true;
-    });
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
+  version = "0.30.1";
+  gitHash = "b23b0267adc668bb22390ccc5772e75946aed492";
+  srcHash = "sha256-d/cfU7L7UDuVHhss4QJYgdBY+nnoxR7jaVk29uaDILE=";
+
+  vendorHash = "sha256-HuEXU0r422ptGpf4d1b00g1ZRDbcgfsSDou4o07NmKY=";
+
+  frontend = buildNpmPackage rec {
+    pname = "stash-ui";
+    inherit version src;
+
+    sourceRoot = "${src.name}/ui/v2.5";
+
+    pnpmDeps = fetchPnpmDeps {
+      inherit
+        pname
+        version
+        src
+        sourceRoot
+        ;
+      fetcherVersion = 3;
+      hash = "sha256-TisTXUSjxkPOGy7E6LSiK05GZFQL6UG+OKg1OHX/Zyk=";
     };
+    npmConfigHook = pnpmConfigHook;
+    npmDeps = pnpmDeps;
 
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
+    nativeBuildInputs = [
+      nodejs
+      pnpmConfigHook
+      pnpm_10
     ];
 
-    subPackages = [ "cmd/stash" ];
+    installPhase = ''
+      runHook preInstall
+
+      mkdir $out
+      mv dist $out
+
+      runHook postInstall
+    '';
 
     postPatch = ''
-      cp -a ${frontend} ui/v2.5/build
+      substituteInPlace codegen.ts \
+        --replace-fail "../../graphql/" "${src}/graphql/"
     '';
 
-    preBuild = ''
-      # `go mod tidy` requires internet access and does nothing
-      echo "skip_mod_tidy: true" >> gqlgen.yml
-      # remove `-trimpath` fron `GOFLAGS` because `gqlgen` does not work with it
-      GOFLAGS="''${GOFLAGS/-trimpath/}" go generate ./cmd/stash
+    buildPhase = ''
+      runHook preBuild
+
+              export HOME=$(mktemp -d)
+              export VITE_APP_DATE='1970-01-01 00:00:00'
+              export VITE_APP_GITHASH=${gitHash}
+              export VITE_APP_STASH_VERSION=v${version}
+              export VITE_APP_NOLEGACY=true
+
+              npm run gqlgen
+              npm run build
+
+              mv build $out
+
+              runHook postBuild
     '';
 
-    strictDeps = true;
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
-      };
-    };
+    dontInstall = true;
+    dontFixup = true;
+  };
+in
+buildGoModule {
+  inherit
+    pname
+    version
+    gitHash
+    vendorHash
+    src
+    ;
 
-    meta = {
-      mainProgram = "stash";
-      description = "Organizer for your adult videos/images";
-      license = lib.licenses.agpl3Only;
-      homepage = "https://stashapp.cc/";
-      changelog = "https://github.com/stashapp/stash/blob/v${finalAttrs.version}/ui/v2.5/src/docs/en/Changelog/v${lib.versions.major finalAttrs.version}${lib.versions.minor finalAttrs.version}0.md";
-      maintainers = with lib.maintainers; [
-        Golo300
-        DrakeTDL
-      ];
-      platforms = [
-        "x86_64-linux"
-        "aarch64-linux"
-        "x86_64-darwin"
-        "aarch64-darwin"
-      ];
+  ldflags = [
+    "-s"
+    "-w"
+    "-X 'github.com/stashapp/stash/internal/build.buildstamp=1970-01-01 00:00:00'"
+    "-X 'github.com/stashapp/stash/internal/build.githash=${gitHash}'"
+    "-X 'github.com/stashapp/stash/internal/build.version=v${version}'"
+    "-X 'github.com/stashapp/stash/internal/build.officialBuild=false'"
+  ];
+  tags = [
+    "sqlite_stat4"
+    "sqlite_math_functions"
+  ];
+
+  subPackages = [ "cmd/stash" ];
+  proxyVendor = true;
+
+  postPatch = ''
+    cp -a ${frontend} ui/v2.5/build
+  '';
+
+  preBuild = ''
+    # `go mod tidy` requires internet access and does nothing
+    echo "skip_mod_tidy: true" >> gqlgen.yml
+    # remove `-trimpath` fron `GOFLAGS` because `gqlgen` does not work with it
+    GOFLAGS="''${GOFLAGS/-trimpath/}" go generate ./cmd/stash
+  '';
+
+  strictDeps = true;
+
+  passthru = {
+    inherit frontend;
+    tests = {
+      inherit (nixosTests) stash;
+      version = testers.testVersion {
+        package = stash;
+        version = "v${version} (${gitHash}) - Unofficial Build - 1970-01-01 00:00:00";
+      };
     };
-  }
-)
+  };
+
+  meta = {
+    mainProgram = "stash";
+    description = "Organizer for your adult videos/images";
+    license = lib.licenses.agpl3Only;
+    homepage = "https://stashapp.cc/";
+    changelog = "https://github.com/stashapp/stash/blob/v${version}/ui/v2.5/src/docs/en/Changelog/v${lib.versions.major version}${lib.versions.minor version}0.md";
+    maintainers = with lib.maintainers; [
+      Golo300
+      DrakeTDL
+    ];
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+      "x86_64-darwin"
+      "aarch64-darwin"
+    ];
+  };
+}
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
