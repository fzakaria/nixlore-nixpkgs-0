From: "Connor Grady" <connor.grady@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] lidarr: modernize
Date: Fri, 30 Oct 2026 16:12:18 +0000
Message-ID: <581035.patch.84aa75878825@nixpkgs.nixlore.dev>
In-Reply-To: <581035@nixpkgs.nixlore.dev>
References: <581035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581035/commits/84aa75878825983feff6e23dc909b01d275e1fce
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/lidarr/package.nix |  70 +++++------
 pkgs/by-name/li/lidarr/update.py   | 181 -----------------------------
 2 files changed, 28 insertions(+), 223 deletions(-)
 delete mode 100644 pkgs/by-name/li/lidarr/update.py

diff --git a/pkgs/by-name/li/lidarr/package.nix b/pkgs/by-name/li/lidarr/package.nix
index 2e16f8cfaabf..f9613d7b2745 100644
--- a/pkgs/by-name/li/lidarr/package.nix
+++ b/pkgs/by-name/li/lidarr/package.nix
@@ -10,33 +10,26 @@
   fixup-yarn-lock,
   nodejs,
   nixosTests,
-  # update script
-  writers,
-  python3Packages,
-  nix,
+  nix-update-script,
   prefetch-yarn-deps,
-  applyPatches,
 }:
 let
-  version = "3.1.0.4875";
-  # The dotnet8 compatibility patches also change `yarn.lock`, so we must pass
-  # the already patched lockfile to `fetchYarnDeps`.
-  src = applyPatches {
-    src = fetchFromGitHub {
-      owner = "Lidarr";
-      repo = "Lidarr";
-      tag = "v${version}";
-      hash = "sha256-RCJlToQw96U8seZaD/QCPL1Pn42yw5iXFWGJCHSHwQw=";
-    };
-    postPatch = ''
-      mv src/NuGet.config NuGet.Config
-    '';
-  };
   rid = dotnetCorePackages.systemToDotnetRid stdenvNoCC.hostPlatform.system;
 in
-buildDotnetModule {
+buildDotnetModule (finalAttrs: {
   pname = "lidarr";
-  inherit version src;
+  version = "3.1.0.4875";
+
+  src = fetchFromGitHub {
+    owner = "Lidarr";
+    repo = "Lidarr";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-RCJlToQw96U8seZaD/QCPL1Pn42yw5iXFWGJCHSHwQw=";
+  };
+
+  postPatch = ''
+    mv src/NuGet.config NuGet.Config
+  '';
 
   strictDeps = true;
   nativeBuildInputs = [
@@ -47,7 +40,7 @@ buildDotnetModule {
   ];
 
   yarnOfflineCache = fetchYarnDeps {
-    yarnLock = "${src}/yarn.lock";
+    yarnLock = "${finalAttrs.src}/yarn.lock";
     hash = "sha256-Jq2O7gvB+PKcz6uDBMg7ox6/Bu+pikXH6JGuLfKG5fI=";
   };
 
@@ -99,8 +92,8 @@ buildDotnetModule {
     "--property:EnableAnalyzers=false"
     "--property:SentryUploadSymbols=false" # Fix Sentry upload failed warnings
     # Override defaults in src/Directory.Build.props that use current time.
-    "--property:Copyright=Copyright 2014-2025 lidarr.audio (GNU General Public v3)"
-    "--property:AssemblyVersion=${version}"
+    "--property:Copyright=Copyright lidarr.audio (${finalAttrs.meta.license.fullName})"
+    "--property:AssemblyVersion=${finalAttrs.versionForDotnet}"
     "--property:AssemblyConfiguration=master"
     "--property:RuntimeIdentifier=${rid}"
   ];
@@ -141,29 +134,17 @@ buildDotnetModule {
   ];
 
   passthru = {
-    tests = {
-      inherit (nixosTests) lidarr;
-    };
+    tests = { inherit (nixosTests) lidarr; };
 
-    updateScript = writers.writePython3 "lidarr-updater" {
-      libraries = with python3Packages; [ requests ];
-      flakeIgnore = [ "E501" ];
-      makeWrapperArgs = [
-        "--prefix"
-        "PATH"
-        ":"
-        (lib.makeBinPath [
-          nix
-          prefetch-yarn-deps
-        ])
-      ];
-    } ./update.py;
+    updateScript = nix-update-script {
+      extraArgs = lib.cli.toCommandLineGNU { } { use-github-releases = true; };
+    };
   };
 
   meta = {
     description = "Usenet/BitTorrent music downloader";
     homepage = "https://lidarr.audio";
-    changelog = "https://github.com/Lidarr/Lidarr/releases/tag/v${version}";
+    changelog = "https://github.com/Lidarr/Lidarr/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [
       ramonacat
@@ -171,6 +152,11 @@ buildDotnetModule {
       connor-grady
     ];
     mainProgram = "Lidarr";
+    sourceProvenance = with lib.sourceTypes; [
+      binaryBytecode
+      binaryNativeCode
+      fromSource
+    ];
     # platforms inherited from dotnet-sdk.
   };
-}
+})
diff --git a/pkgs/by-name/li/lidarr/update.py b/pkgs/by-name/li/lidarr/update.py
deleted file mode 100644
index 2e864e766f28..000000000000
--- a/pkgs/by-name/li/lidarr/update.py
+++ /dev/null
@@ -1,181 +0,0 @@
-import json
-import os
-import pathlib
-import requests
-import shutil
-import subprocess
-import sys
-import tempfile
-
-
-def replace_in_file(file_path, replacements):
-    file_contents = pathlib.Path(file_path).read_text()
-    for old, new in replacements.items():
-        if old == new:
-            continue
-        updated_file_contents = file_contents.replace(old, new)
-        # A dumb way to check that we’ve actually replaced the string.
-        if file_contents == updated_file_contents:
-            print(f"no string to replace: {old} → {new}", file=sys.stderr)
-            sys.exit(1)
-        file_contents = updated_file_contents
-    with tempfile.NamedTemporaryFile(mode="w") as t:
-        t.write(file_contents)
-        t.flush()
-        shutil.copyfile(t.name, file_path)
-
-
-def nix_hash_to_sri(hash):
-    return subprocess.run(
-        [
-            "nix",
-            "--extra-experimental-features", "nix-command",
-            "hash",
-            "to-sri",
-            "--type", "sha256",
-            "--",
-            hash,
-        ],
-        stdout=subprocess.PIPE,
-        text=True,
-        check=True,
-    ).stdout.rstrip()
-
-
-nixpkgs_path = "."
-attr_path = os.getenv("UPDATE_NIX_ATTR_PATH", "lidarr")
-
-package_attrs = json.loads(subprocess.run(
-    [
-        "nix",
-        "--extra-experimental-features", "nix-command",
-        "eval",
-        "--json",
-        "--file", nixpkgs_path,
-        "--apply", """p: {
-          dir = dirOf p.meta.position;
-          version = p.version;
-          sourceHash = p.src.src.outputHash;
-          yarnHash = p.yarnOfflineCache.outputHash;
-        }""",
-        "--",
-        attr_path,
-    ],
-    stdout=subprocess.PIPE,
-    text=True,
-    check=True,
-).stdout)
-
-old_version = package_attrs["version"]
-new_version = old_version
-
-# Note that we use Lidarr API instead of GitHub to fetch latest stable release.
-# This corresponds to the Updates tab in the web UI. See also
-# https://github.com/Lidarr/Lidarr/blob/350860e524029b7fb4165ed14fbcabb11217ada2/src/NzbDrone.Core/Update/UpdatePackageProvider.cs
-version_update = requests.get(
-    f"https://lidarr.servarr.com/v1/update/master?version={old_version}&includeMajorVersion=true",
-).json()
-if version_update["available"]:
-    new_version = version_update["updatePackage"]["version"]
-
-if new_version == old_version:
-    sys.exit()
-
-source_nix_hash, source_store_path = subprocess.run(
-    [
-        "nix-prefetch-url",
-        "--name", "source",
-        "--unpack",
-        "--print-path",
-        f"https://github.com/Lidarr/Lidarr/archive/v{new_version}.tar.gz",
-    ],
-    stdout=subprocess.PIPE,
-    text=True,
-    check=True,
-).stdout.rstrip().split("\n")
-
-old_source_hash = package_attrs["sourceHash"]
-new_source_hash = nix_hash_to_sri(source_nix_hash)
-
-package_dir = package_attrs["dir"]
-package_file_name = "package.nix"
-deps_file_name = "deps.json"
-
-# To update deps.nix, we copy the package to a temporary directory and run
-# passthru.fetch-deps script there.
-with tempfile.TemporaryDirectory() as work_dir:
-    package_file = os.path.join(work_dir, package_file_name)
-    deps_file = os.path.join(work_dir, deps_file_name)
-
-    shutil.copytree(package_dir, work_dir, dirs_exist_ok=True)
-
-    replace_in_file(package_file, {
-        # NB unlike hashes, versions are likely to be used in code or comments.
-        # Try to be more specific to avoid false positive matches.
-        f"version = \"{old_version}\"": f"version = \"{new_version}\"",
-        old_source_hash: new_source_hash,
-    })
-
-    # We need access to the patched and updated src to get the patched
-    # `yarn.lock`.
-    patched_src = os.path.join(work_dir, "patched-src")
-    subprocess.run(
-        [
-            "nix",
-            "--extra-experimental-features", "nix-command",
-            "build",
-            "--impure",
-            "--nix-path", "",
-            "--include", f"nixpkgs={nixpkgs_path}",
-            "--include", f"package={package_file}",
-            "--expr", "(import <nixpkgs> { }).callPackage <package> { }",
-            "--out-link", patched_src,
-            "src",
-        ],
-        check=True,
-    )
-    old_yarn_hash = package_attrs["yarnHash"]
-    new_yarn_hash = nix_hash_to_sri(subprocess.run(
-        [
-            "prefetch-yarn-deps",
-            # does not support "--" separator :(
-            # Also --verbose writes to stdout, yikes.
-            os.path.join(patched_src, "yarn.lock"),
-        ],
-        stdout=subprocess.PIPE,
-        text=True,
-        check=True,
-    ).stdout.rstrip())
-
-    replace_in_file(package_file, {
-        old_yarn_hash: new_yarn_hash,
-    })
-
-    # Generate nuget-to-json dependency lock file.
-    fetch_deps = os.path.join(work_dir, "fetch-deps")
-    subprocess.run(
-        [
-            "nix",
-            "--extra-experimental-features", "nix-command",
-            "build",
-            "--impure",
-            "--nix-path", "",
-            "--include", f"nixpkgs={nixpkgs_path}",
-            "--include", f"package={package_file}",
-            "--expr", "(import <nixpkgs> { }).callPackage <package> { }",
-            "--out-link", fetch_deps,
-            "passthru.fetch-deps",
-        ],
-        check=True,
-    )
-    subprocess.run(
-        [
-            fetch_deps,
-            deps_file,
-        ],
-        stdout=subprocess.DEVNULL,
-        check=True,
-    )
-
-    shutil.copy(deps_file, os.path.join(package_dir, deps_file_name))
-    shutil.copy(package_file, os.path.join(package_dir, package_file_name))
