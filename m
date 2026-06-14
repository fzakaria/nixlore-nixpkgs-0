From: =?utf-8?b?TWFyY28gIkNhcHlwYXJhIiBLw7ZwY2tl?= <hello@capypara.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] jetbrains.oss: refresh lockfile, make rules_go stable
Date: Sun, 14 Jun 2026 12:17:59 +0000
Message-ID: <531637.patch.4f1e2927d6ec@nixpkgs.nixlore.dev>
In-Reply-To: <531637@nixpkgs.nixlore.dev>
References: <531637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531637/commits/4f1e2927d6ec8bdb724e87384ba44b041d36c8d3
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See comment in bazel-downloader.cfg

Assisted-By: Claude Code (Fable 5)
---
 .../editors/jetbrains/ides/idea-oss.nix       |   3 +-
 .../editors/jetbrains/ides/pycharm-oss.nix    |   3 +-
 .../jetbrains/source/bazel-downloader.cfg     |  12 ++
 .../editors/jetbrains/source/build.nix        | 105 ++++++++++++------
 .../jetbrains_nix_updater/update_src.py       |  37 ++++--
 5 files changed, 117 insertions(+), 43 deletions(-)
 create mode 100644 pkgs/applications/editors/jetbrains/source/bazel-downloader.cfg

diff --git a/pkgs/applications/editors/jetbrains/ides/idea-oss.nix b/pkgs/applications/editors/jetbrains/ides/idea-oss.nix
index a5f237173863..29dedf6d9409 100644
--- a/pkgs/applications/editors/jetbrains/ides/idea-oss.nix
+++ b/pkgs/applications/editors/jetbrains/ides/idea-oss.nix
@@ -40,8 +40,9 @@ let
         rev = "694f4e0ff33369796b1aaf52a5d11e3128003299";
         hash = "sha256-Cj158kkb8jr9t5mMmMcelkwRzkvmfV1sdG+LVFytLPM=";
       };
+      lockfileHash = "sha256-LtJ3zPYozbFenJwCq8RqVDukzIoZRwN2rDWs816LMBU=";
       repoCacheFODHashes = {
-        x86_64-linux = "sha256-tTlUP8DcSS2lemXtDIu4QTcvi65PAM0FaU5i8XCKY7Q=";
+        x86_64-linux = "sha256-0eIwEmonQIIo5CPWs58CphIovg5ep+d63yJu/9RkR5s=";
       };
     };
     # update-script-end: source-args
diff --git a/pkgs/applications/editors/jetbrains/ides/pycharm-oss.nix b/pkgs/applications/editors/jetbrains/ides/pycharm-oss.nix
index 906cfcb9eae1..ebffa4957578 100644
--- a/pkgs/applications/editors/jetbrains/ides/pycharm-oss.nix
+++ b/pkgs/applications/editors/jetbrains/ides/pycharm-oss.nix
@@ -39,8 +39,9 @@ let
         rev = "694f4e0ff33369796b1aaf52a5d11e3128003299";
         hash = "sha256-Cj158kkb8jr9t5mMmMcelkwRzkvmfV1sdG+LVFytLPM=";
       };
+      lockfileHash = "sha256-LtJ3zPYozbFenJwCq8RqVDukzIoZRwN2rDWs816LMBU=";
       repoCacheFODHashes = {
-        x86_64-linux = "sha256-Jk2kFih5G4xU4IRNXKKYf5Gqus2RmMI07zhMk3tXBx8=";
+        x86_64-linux = "sha256-qFYqWFDY1AeMCBM9xzvobLerWwmokzDXZzp4tiYYvOM=";
       };
     };
     # update-script-end: source-args
diff --git a/pkgs/applications/editors/jetbrains/source/bazel-downloader.cfg b/pkgs/applications/editors/jetbrains/source/bazel-downloader.cfg
new file mode 100644
index 000000000000..9ca6d29f2aa3
--- /dev/null
+++ b/pkgs/applications/editors/jetbrains/source/bazel-downloader.cfg
@@ -0,0 +1,12 @@
+# rules_go's go_sdk module extension (via rules_android) downloads the unpinned, mutable Go release
+# feed https://go.dev/dl/?mode=json&include=all every time it is evaluated, to look up SDK archive hashes.
+# Bazel 8 stores this checksum-less download in the repository cache, so the repo cache
+# FOD hash broke whenever a new Go version/RC was published. The build never actually
+# uses a Go SDK, and rules_go explicitly tolerates this download failing (it has a fallback for network-less
+# builds), so we block the hosts entirely.
+#
+# Once intellij-community updates to Bazel 9, we can evaluate removing this file again, as then module extension
+# "facts" are a thing (info is stored in the lockfile), rules_go already uses those, but since Bazel 8.4 doesn't
+# know what to do with it, the hashes aren't in the lockfile with Bazel 8.
+block go.dev
+block golang.google.cn
diff --git a/pkgs/applications/editors/jetbrains/source/build.nix b/pkgs/applications/editors/jetbrains/source/build.nix
index 494d6980cb64..5dbc380bc8e2 100644
--- a/pkgs/applications/editors/jetbrains/source/build.nix
+++ b/pkgs/applications/editors/jetbrains/source/build.nix
@@ -56,9 +56,10 @@ let
 
   localJdkVersion = "local_jdk_21";
   bazelArgs = [
-    "--lockfile_mode=off"
     "--features=-module_maps"
     "--host_features=-module_maps"
+    # See comment in bazel-downloader.cfg
+    "--experimental_downloader_config=${./bazel-downloader.cfg}"
   ];
 
   jbr = jetbrains.jdk-no-jcef-21;
@@ -219,39 +220,6 @@ let
     else
       "//build:i_build_target";
 
-  pname = "${buildType}-oss";
-
-in
-bazel.package {
-  inherit version;
-  name = "${pname}-${version}.tar.gz";
-  src = ideaSrc;
-
-  buildInputs = [
-    zlib
-    stdenv.cc
-    libxi
-    libxtst
-    alsa-lib
-    libxrender
-    libxcrypt-legacy
-    xz
-    ncurses
-    libxml2_13
-    libpanel
-    python3
-  ];
-
-  nativeBuildInputs = [
-    stdenv.cc
-    bash
-  ];
-
-  bazel = bazel;
-  targets = [ bazelTarget ];
-  registry = bazelRegistry;
-  commandArgs = bazelArgs;
-
   postUnpack = ''
     ln -s ${androidSrc} "$sourceRoot/android"
   '';
@@ -288,6 +256,71 @@ bazel.package {
     ../patches/bump-jackson-core-in-source.patch
   ];
 
+  # The MODULE.bazel.lock is invalidated by our patches, so refresh it in a
+  # separate FOD and inject it into the builds below.
+  refreshedLockfile = bazel.derivation {
+    inherit
+      version
+      patches
+      postUnpack
+      bazel
+      ;
+    src = ideaSrc;
+    name = "intellij-community-module-lockfile";
+
+    targets = [ ];
+    registry = bazelRegistry;
+    command = "mod deps";
+    commandArgs = bazelArgs ++ [ "--lockfile_mode=refresh" ];
+
+    bazelPreBuild = ''
+      # Patch the version number (remove JetBrains/ prefix)
+      substituteInPlace .bazelversion --replace-fail "JetBrains/" ""
+    '';
+
+    installPhase = ''
+      cp MODULE.bazel.lock $out
+    '';
+
+    outputHash = bazelConfig.lockfileHash;
+    outputHashAlgo = "sha256";
+  };
+
+  pname = "${buildType}-oss";
+
+in
+bazel.package {
+  inherit version;
+  name = "${pname}-${version}.tar.gz";
+  src = ideaSrc;
+
+  buildInputs = [
+    zlib
+    stdenv.cc
+    libxi
+    libxtst
+    alsa-lib
+    libxrender
+    libxcrypt-legacy
+    xz
+    ncurses
+    libxml2_13
+    libpanel
+    python3
+  ];
+
+  nativeBuildInputs = [
+    stdenv.cc
+    bash
+  ];
+
+  bazel = bazel;
+  targets = [ bazelTarget ];
+  registry = bazelRegistry;
+  commandArgs = bazelArgs;
+
+  inherit postUnpack patches;
+
   autoPatchelfVendorDirs = [
     "toolchains_llvm++llvm+llvm_toolchain_llvm"
     "rules_python++python+python_3_11_x86_64-unknown-linux-gnu"
@@ -298,6 +331,9 @@ bazel.package {
 
   bazelPreBuild = ''
     ## BAZEL PATCHES
+    # Replace upstream's lockfile with the refreshed one
+    install -m 644 ${refreshedLockfile} MODULE.bazel.lock
+
     # Patch the version number (remove JetBrains/ prefix)
     substituteInPlace .bazelversion --replace-fail "JetBrains/" ""
     substituteInPlace platform/build-scripts/bazel/.bazelversion --replace-fail "JetBrains/" ""
@@ -372,6 +408,7 @@ bazel.package {
   };
 
   passthru = {
+    bazelLockfile = refreshedLockfile;
     inherit
       version
       buildNumber
diff --git a/pkgs/applications/editors/jetbrains/updater/jetbrains_nix_updater/update_src.py b/pkgs/applications/editors/jetbrains/updater/jetbrains_nix_updater/update_src.py
index f93231cbabf4..ded6ab6af526 100644
--- a/pkgs/applications/editors/jetbrains/updater/jetbrains_nix_updater/update_src.py
+++ b/pkgs/applications/editors/jetbrains/updater/jetbrains_nix_updater/update_src.py
@@ -194,28 +194,30 @@ async def get_bazel_config(intellij_outpath: Path) -> BazelConfig:
     )
 
 
-async def prebuild_repo_cache(
+async def prebuild_fod(
     config: UpdaterConfig,
     system: str,
     machine: str,
     ide_name: str,
+    attr: str,
+    label: str,
     drv_path: Path,
     placeholder_hash: str,
 ):
     if system != platform.system() or machine != platform.machine():
         print(
-            f"[!] Skipping repoCacheFODHashes generation for {machine}-{system.lower()}: can not build - please update manually."
+            f"[!] Skipping {label} generation for {machine}-{system.lower()}: can not build - please update manually."
         )
         return
 
     print(
-        f"[*] Generating repoCacheFODHash for {machine}-{system.lower()}: this can take a long time"
+        f"[*] Generating {label} for {machine}-{system.lower()}: this can take a long time"
     )
     hash = await run_command(
         [
             "nurl",
             "--expr",
-            f'(import {config.nixpkgs_root} {{}}).jetbrains."{ide_name}".src.bazelRepoCache',
+            f'(import {config.nixpkgs_root} {{}}).jetbrains."{ide_name}".src.{attr}',
         ]
     )
 
@@ -249,6 +251,7 @@ async def run_src_update(ide: Ide, info: VersionInfo, config: UpdaterConfig) ->
     )
 
     DUMMY_HASH_X86_64_LINUX = f"sha256-{'0' * 43}"
+    DUMMY_HASH_LOCKFILE = f"sha256-{'1' * 43}"
 
     try:
         await replace_blocks(
@@ -280,6 +283,7 @@ async def run_src_update(ide: Ide, info: VersionInfo, config: UpdaterConfig) ->
                                 rev = "{bazel_config.registry_rev}";
                                 hash = "{bazel_config.registry_hash}";
                             }};
+                            lockfileHash = "{DUMMY_HASH_LOCKFILE}";
                             repoCacheFODHashes = {{
                                 x86_64-linux = "{DUMMY_HASH_X86_64_LINUX}";
                             }};
@@ -292,9 +296,28 @@ async def run_src_update(ide: Ide, info: VersionInfo, config: UpdaterConfig) ->
         print(f"[!] Writing update info to file failed: {e}", file=sys.stderr)
         return False
 
-    # Refresh vendor FOD hash
-    await prebuild_repo_cache(
-        config, "Linux", "x86_64", ide.name, ide.drv_path, DUMMY_HASH_X86_64_LINUX
+    # Refresh the lockfile FOD hash first: the repo cache build injects the lockfile
+    await prebuild_fod(
+        config,
+        "Linux",
+        "x86_64",
+        ide.name,
+        "bazelLockfile",
+        "lockfileHash",
+        ide.drv_path,
+        DUMMY_HASH_LOCKFILE,
+    )
+
+    # Refresh repo cache FOD hash
+    await prebuild_fod(
+        config,
+        "Linux",
+        "x86_64",
+        ide.name,
+        "bazelRepoCache",
+        "repoCacheFODHashes",
+        ide.drv_path,
+        DUMMY_HASH_X86_64_LINUX,
     )
 
     return True
