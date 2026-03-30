From: "Alexander Ratajczak" <a4blue@hotmail.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stash: 0.29.1 -> 0.31.1
Date: Mon, 30 Mar 2026 19:51:45 +0000
Message-ID: <505090.patch.074468cf300e@nixpkgs.nixlore.dev>
In-Reply-To: <505090@nixpkgs.nixlore.dev>
References: <505090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505090/commits/074468cf300eeefb3e12b253598ff1fb8efa6b91
X-GitHub-Login: a4blue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stash/package.nix  | 60 +++++++++++++++-------
 pkgs/by-name/st/stash/update.py    | 82 ------------------------------
 pkgs/by-name/st/stash/version.json | 12 ++---
 3 files changed, 47 insertions(+), 107 deletions(-)
 delete mode 100755 pkgs/by-name/st/stash/update.py

diff --git a/pkgs/by-name/st/stash/package.nix b/pkgs/by-name/st/stash/package.nix
index e9dcfcf0168a..3d58672a0574 100644
--- a/pkgs/by-name/st/stash/package.nix
+++ b/pkgs/by-name/st/stash/package.nix
@@ -1,15 +1,16 @@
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
   inherit (lib.importJSON ./version.json)
@@ -17,7 +18,7 @@ let
     srcHash
     vendorHash
     version
-    yarnHash
+    pnpmHash
     ;
 
   pname = "stash";
@@ -25,23 +26,43 @@ in
 buildGoModule (
   finalAttrs:
   let
-    frontend = stdenv.mkDerivation (final: {
+    pnpmDeps = fetchPnpmDeps {
+      inherit
+        pname
+        version
+        ;
+      fetcherVersion = 3;
+      hash = finalAttrs.pnpmHash;
+      src = finalAttrs.src;
+      sourceRoot = "${finalAttrs.src.name}/ui/v2.5";
+      pnpm = pnpm_10;
+    };
+    frontend = buildNpmPackage (final: {
       pname = "${finalAttrs.pname}-ui";
       inherit (finalAttrs) version gitHash;
-      src = "${finalAttrs.src}/ui/v2.5";
+      src = finalAttrs.src;
+      sourceRoot = "${finalAttrs.src.name}/ui/v2.5";
 
-      yarnOfflineCache = fetchYarnDeps {
-        yarnLock = "${final.src}/yarn.lock";
-        hash = finalAttrs.yarnHash;
-      };
+      npmConfigHook = pnpmConfigHook;
+
+      npmDeps = pnpmDeps;
+      pnpmDeps = pnpmDeps;
 
       nativeBuildInputs = [
-        yarnConfigHook
-        yarnBuildHook
-        # Needed for executing package.json scripts
         nodejs
+        pnpmConfigHook
+        pnpm_10
       ];
 
+      installPhase = ''
+        runHook preInstall
+
+        mkdir $out
+        mv dist $out
+
+        runHook postInstall
+      '';
+
       postPatch = ''
         substituteInPlace codegen.ts \
           --replace-fail "../../graphql/" "${finalAttrs.src}/graphql/"
@@ -52,12 +73,12 @@ buildGoModule (
 
         export HOME=$(mktemp -d)
         export VITE_APP_DATE='1970-01-01 00:00:00'
-        export VITE_APP_GITHASH=${finalAttrs.gitHash}
-        export VITE_APP_STASH_VERSION=v${finalAttrs.version}
+        export VITE_APP_GITHASH=${gitHash}
+        export VITE_APP_STASH_VERSION=v${version}
         export VITE_APP_NOLEGACY=true
 
-        yarn --offline run gqlgen
-        yarn --offline build
+        npm run gqlgen
+        npm run build
 
         mv build $out
 
@@ -73,7 +94,7 @@ buildGoModule (
       pname
       version
       gitHash
-      yarnHash
+      pnpmHash
       vendorHash
       ;
 
@@ -112,9 +133,10 @@ buildGoModule (
 
     strictDeps = true;
 
+    proxyVendor = true;
+
     passthru = {
       inherit frontend;
-      updateScript = ./update.py;
       tests = {
         inherit (nixosTests) stash;
         version = testers.testVersion {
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
index db05c8eee830..a229108c1a25 100644
--- a/pkgs/by-name/st/stash/version.json
+++ b/pkgs/by-name/st/stash/version.json
@@ -1,7 +1,7 @@
 {
-  "version": "0.29.1",
-  "gitHash": "869cbd49",
-  "srcHash": "sha256-OM2tpa8m4QuUs/HABRt8t/WHNeHWtrbJPZvlKBHcj9Y=",
-  "yarnHash": "sha256-E5JJZa+P83CnNDyhfrMwjC0xoXIV2DfyslQTLard4uE=",
-  "vendorHash": "sha256-1YVtA+kE7QHW/ACr9GPh7P0yQHdmF2NdrQR06ke2idY="
-}
+  "version": "0.31.0",
+  "gitHash": "2da8074",
+  "srcHash": "sha256-OeaoByGaLAFoYEW2EMabkOuXS5LF5Q1J62QwDHK59G0=",
+  "pnpmHash": "sha256-l7vQnLsroPCbbYWOdj+w9+1FegVCjdojGM8C5gOO9c8=",
+  "vendorHash": "sha256-jv93Pkn8UqasHK4QyyU9u+S6g9/fLNHK72/h92OB/rg="
+}
\ No newline at end of file
