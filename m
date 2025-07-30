From: "Farid Zakaria" <fzakaria@confluent.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] starpls: 0.1.21 -> 0.1.21 built from source
Date: Wed, 30 Jul 2025 23:30:14 +0000
Message-ID: <429706.patch.3779d87a6102@nixpkgs.nixlore.dev>
In-Reply-To: <429706@nixpkgs.nixlore.dev>
References: <429706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429706/commits/3779d87a6102149a1a452586776b304f5690efcd
X-GitHub-Login: fzakaria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* Change from building with Bazel to buildRustPackage
---
 pkgs/by-name/st/starpls/manifest.json | 21 ---------
 pkgs/by-name/st/starpls/package.nix   | 54 +++++++++-------------
 pkgs/by-name/st/starpls/update.py     | 66 ---------------------------
 3 files changed, 22 insertions(+), 119 deletions(-)
 delete mode 100644 pkgs/by-name/st/starpls/manifest.json
 delete mode 100755 pkgs/by-name/st/starpls/update.py

diff --git a/pkgs/by-name/st/starpls/manifest.json b/pkgs/by-name/st/starpls/manifest.json
deleted file mode 100644
index 529f77ca2077..000000000000
--- a/pkgs/by-name/st/starpls/manifest.json
+++ /dev/null
@@ -1,21 +0,0 @@
-{
-  "version": "0.1.21",
-  "assets": {
-    "x86_64-linux": {
-      "url": "https://github.com/withered-magic/starpls/releases/download/v0.1.21/starpls-linux-amd64",
-      "hash": "sha256-RWkuy52UoZoVseeyQKzf9XAveM0iGI2sQeGHnLi9zc8="
-    },
-    "aarch64-linux": {
-      "url": "https://github.com/withered-magic/starpls/releases/download/v0.1.21/starpls-linux-aarch64",
-      "hash": "sha256-SIyHNl0O4HrNtA3561Np4ROtfZbA+OwS/qjIDp4S54E="
-    },
-    "x86_64-darwin": {
-      "url": "https://github.com/withered-magic/starpls/releases/download/v0.1.21/starpls-darwin-amd64",
-      "hash": "sha256-cfAITd3t1Z9EUbgf6jyMl9xRpIUpKTN4C+zJL315AjQ="
-    },
-    "aarch64-darwin": {
-      "url": "https://github.com/withered-magic/starpls/releases/download/v0.1.21/starpls-darwin-arm64",
-      "hash": "sha256-gtcb9sFQOKHGQtzVsm0iUCcoMA5B9ZrwZDzQdiXhakc="
-    }
-  }
-}
diff --git a/pkgs/by-name/st/starpls/package.nix b/pkgs/by-name/st/starpls/package.nix
index 7cbe984d31c7..1fc220fdb04c 100644
--- a/pkgs/by-name/st/starpls/package.nix
+++ b/pkgs/by-name/st/starpls/package.nix
@@ -1,57 +1,47 @@
 {
+  rustPlatform,
   lib,
-  stdenv,
-  fetchurl,
-  autoPatchelfHook,
   testers,
-  starpls,
+  fetchFromGitHub,
+  protobuf,
 }:
-
-let
-  manifest = lib.importJSON ./manifest.json;
-in
-stdenv.mkDerivation (finalAttrs: {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "starpls";
-  version = manifest.version;
-
-  src =
-    let
-      system = stdenv.hostPlatform.system;
-    in
-    fetchurl (manifest.assets.${system} or (throw "Unsupported system: ${system}"));
-
-  dontUnpack = true;
-  dontConfigure = true;
-  dontBuild = true;
+  version = "0.1.21";
+
+  src = fetchFromGitHub {
+    owner = "withered-magic";
+    repo = "starpls";
+    # https://github.com/withered-magic/starpls/commit/96ef5d0548748745756c421960e0ebb5cfbef963
+    rev = "96ef5d0548748745756c421960e0ebb5cfbef963";
+    hash = "sha256-PymdSITGeSxKwcLnsJPKc73E8VDS8SSRBRRNQSKvnbU=";
+  };
 
-  nativeBuildInputs = lib.optionals stdenv.hostPlatform.isElf [
-    autoPatchelfHook
-  ];
+  cargoHash = "sha256-yovv8ox7TtSOxGW+YKYr/ED4cq7P7T7vSqoXBFhFGb4=";
 
-  buildInputs = lib.optionals stdenv.hostPlatform.isElf [
-    (lib.getLib stdenv.cc.cc)
+  nativeBuildInputs = [
+    protobuf
   ];
 
-  installPhase = ''
-    install -D $src $out/bin/starpls
-  '';
+  # The tests assume Bazel build and environment variables set like
+  # RUNFILES_DIR which don't have an equivalent in Cargo.
+  doCheck = false;
 
   passthru = {
     tests.version = testers.testVersion {
-      package = starpls;
+      package = finalAttrs.finalPackage;
       command = "starpls version";
       version = "v${finalAttrs.version}";
     };
-    updateScript = ./update.py;
   };
 
   meta = {
     description = "Language server for Starlark";
     homepage = "https://github.com/withered-magic/starpls";
     license = lib.licenses.asl20;
-    platforms = builtins.attrNames manifest.assets;
+    platforms = lib.platforms.all;
     maintainers = with lib.maintainers; [ aaronjheng ];
-    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    sourceProvenance = with lib.sourceTypes; [ fromSource ];
     mainProgram = "starpls";
   };
 })
diff --git a/pkgs/by-name/st/starpls/update.py b/pkgs/by-name/st/starpls/update.py
deleted file mode 100755
index 5b397e3d0c00..000000000000
--- a/pkgs/by-name/st/starpls/update.py
+++ /dev/null
@@ -1,66 +0,0 @@
-#!/usr/bin/env nix-shell
-#! nix-shell -i python -p "python3.withPackages (ps: with ps; [ ps.httpx ps.socksio ])"
-
-import json
-import os
-import pathlib
-import subprocess
-
-import httpx
-
-platforms = {
-    "x86_64-linux": "linux-amd64",
-    "aarch64-linux": "linux-aarch64",
-    "x86_64-darwin": "darwin-amd64",
-    "aarch64-darwin": "darwin-arm64",
-}
-
-if __name__ == "__main__":
-    headers = {}
-    token = os.getenv("GITHUB_TOKEN")
-    if token is not None:
-        headers["Authorization"] = "Bearer {}".format(token)
-
-    resp = httpx.get(
-        "https://api.github.com/repos/withered-magic/starpls/releases/latest",
-        headers=headers,
-    )
-
-    latest_release = resp.json().get("tag_name")
-    version = latest_release.removeprefix("v")
-
-    assets = {
-        "version": version,
-        "assets": {},
-    }
-
-    for k, v in platforms.items():
-        url = "https://github.com/withered-magic/starpls/releases/download/v{}/starpls-{}".format(
-            version, v
-        )
-
-        process = subprocess.run(
-            ["nix-prefetch-url", "--type", "sha256", url],
-            capture_output=True,
-            text=True,
-        )
-
-        process.check_returncode()
-
-        process = subprocess.run(
-            ["nix-hash", "--type", "sha256", "--to-sri", process.stdout.rstrip()],
-            capture_output=True,
-            text=True,
-        )
-
-        process.check_returncode()
-
-        hash = process.stdout.rstrip()
-        assets["assets"][k] = {
-            "url": url,
-            "hash": hash,
-        }
-
-    (pathlib.Path(__file__).parent / "manifest.json").write_text(
-        json.dumps(assets, indent=2) + "\n"
-    )
