From: "Arian van Putten" <arian@arianvp.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] nixos/image/repart: rename repart-image.nix to build-repart-image.nix
Date: Sun, 01 Feb 2026 14:46:13 +0000
Message-ID: <485950.patch.43c12f6cf9d9@nixpkgs.nixlore.dev>
In-Reply-To: <485950@nixpkgs.nixlore.dev>
References: <485950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485950/commits/43c12f6cf9d9b1818a3270ea926791409765a3b4
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/image/build-repart-image.nix | 240 +++++++++++++++++++++
 nixos/modules/image/repart-image.nix       | 240 ---------------------
 nixos/modules/image/repart.nix             |   2 +-
 3 files changed, 241 insertions(+), 241 deletions(-)
 create mode 100644 nixos/modules/image/build-repart-image.nix
 delete mode 100644 nixos/modules/image/repart-image.nix

diff --git a/nixos/modules/image/build-repart-image.nix b/nixos/modules/image/build-repart-image.nix
new file mode 100644
index 000000000000..9b4447b18816
--- /dev/null
+++ b/nixos/modules/image/build-repart-image.nix
@@ -0,0 +1,240 @@
+# This is an expression meant to be called from `./repart.nix`, it is NOT a
+# NixOS module that can be imported.
+
+{
+  lib,
+  stdenvNoCC,
+  runCommand,
+  python3,
+  black,
+  ruff,
+  mypy,
+  systemd,
+  fakeroot,
+  util-linux,
+
+  # filesystem tools
+  dosfstools,
+  mtools,
+  e2fsprogs,
+  squashfsTools,
+  erofs-utils,
+  btrfs-progs,
+  xfsprogs,
+
+  # compression tools
+  zstd,
+  xz,
+  zeekstd,
+
+  # arguments
+  name,
+  version,
+  baseName,
+  compression,
+  fileSystems,
+  finalPartitions,
+  split,
+  seed,
+  definitionsDirectory,
+  imageSize ? "auto",
+  sectorSize,
+  mkfsEnv ? { },
+  createEmpty ? true,
+}:
+
+let
+  systemdArch =
+    let
+      inherit (stdenvNoCC) hostPlatform;
+    in
+    if hostPlatform.isAarch32 then
+      "arm"
+    else if hostPlatform.isAarch64 then
+      "arm64"
+    else if hostPlatform.isx86_32 then
+      "x86"
+    else if hostPlatform.isx86_64 then
+      "x86-64"
+    else if hostPlatform.isMips32 then
+      "mips-le"
+    else if hostPlatform.isMips64 then
+      "mips64-le"
+    else if hostPlatform.isPower then
+      "ppc"
+    else if hostPlatform.isPower64 then
+      "ppc64"
+    else if hostPlatform.isRiscV32 then
+      "riscv32"
+    else if hostPlatform.isRiscV64 then
+      "riscv64"
+    else if hostPlatform.isS390 then
+      "s390"
+    else if hostPlatform.isS390x then
+      "s390x"
+    else if hostPlatform.isLoongArch64 then
+      "loongarch64"
+    else if hostPlatform.isAlpha then
+      "alpha"
+    else
+      hostPlatform.parsed.cpu.name;
+
+  amendRepartDefinitions =
+    runCommand "amend-repart-definitions.py"
+      {
+        # TODO: ruff does not splice properly in nativeBuildInputs
+        depsBuildBuild = [ ruff ];
+        nativeBuildInputs = [
+          python3
+          black
+          mypy
+        ];
+      }
+      ''
+        install ${./amend-repart-definitions.py} $out
+        patchShebangs --build $out
+
+        black --check --diff $out
+        ruff check --line-length 88 $out
+        mypy --strict $out
+      '';
+
+  fileSystemToolMapping = {
+    "vfat" = [
+      dosfstools
+      mtools
+    ];
+    "ext4" = [ e2fsprogs.bin ];
+    "squashfs" = [ squashfsTools ];
+    "erofs" = [ erofs-utils ];
+    "btrfs" = [ btrfs-progs ];
+    "xfs" = [ xfsprogs ];
+    "swap" = [ util-linux ];
+  };
+
+  fileSystemTools = builtins.concatMap (f: fileSystemToolMapping."${f}") fileSystems;
+
+  compressionPkg =
+    {
+      "zstd" = zstd;
+      "xz" = xz;
+      "zstd-seekable" = zeekstd;
+    }
+    ."${compression.algorithm}";
+
+  compressionCommand =
+    {
+      "zstd" = "zstd --no-progress --threads=$NIX_BUILD_CORES -${toString compression.level}";
+      "xz" = "xz --keep --verbose --threads=$NIX_BUILD_CORES -${toString compression.level}";
+      "zstd-seekable" =
+        "zeekstd --no-progress --frame-size 2M --compression-level ${toString compression.level}";
+    }
+    ."${compression.algorithm}";
+in
+stdenvNoCC.mkDerivation (
+  finalAttrs:
+  (
+    if (version != null) then
+      {
+        pname = name;
+        inherit version;
+      }
+    else
+      { inherit name; }
+  )
+  // {
+    __structuredAttrs = true;
+
+    # the image will be self-contained so we can drop references
+    # to the closure that was used to build it
+    unsafeDiscardReferences.out = true;
+
+    nativeBuildInputs = [
+      systemd
+      util-linux
+      fakeroot
+    ]
+    ++ lib.optionals (compression.enable) [
+      compressionPkg
+    ]
+    ++ fileSystemTools;
+
+    env = mkfsEnv;
+
+    inherit finalPartitions definitionsDirectory;
+
+    partitionsJSON = builtins.toJSON finalAttrs.finalPartitions;
+
+    # relative path to the repart definitions that are read by systemd-repart
+    finalRepartDefinitions = "repart.d";
+
+    systemdRepartFlags = [
+      "--architecture=${systemdArch}"
+      "--dry-run=no"
+      "--size=${imageSize}"
+      "--definitions=${finalAttrs.finalRepartDefinitions}"
+      "--split=${lib.boolToString split}"
+      "--json=pretty"
+    ]
+    ++ lib.optionals (seed != null) [
+      "--seed=${seed}"
+    ]
+    ++ lib.optionals createEmpty [
+      "--empty=create"
+    ]
+    ++ lib.optionals (sectorSize != null) [
+      "--sector-size=${toString sectorSize}"
+    ];
+
+    dontUnpack = true;
+    dontConfigure = true;
+    dontFixup = true;
+    doCheck = false;
+
+    patchPhase = ''
+      runHook prePatch
+
+      amendedRepartDefinitionsDir=$(${amendRepartDefinitions} <(echo "$partitionsJSON") $definitionsDirectory)
+      ln -vs $amendedRepartDefinitionsDir $finalRepartDefinitions
+
+      runHook postPatch
+    '';
+
+    buildPhase = ''
+      runHook preBuild
+
+      echo "Building image with systemd-repart..."
+      unshare --map-root-user fakeroot systemd-repart \
+        ''${systemdRepartFlags[@]} \
+        ${baseName}.raw \
+        | tee repart-output.json
+
+      runHook postBuild
+    '';
+
+    installPhase = ''
+      runHook preInstall
+
+      mkdir -p $out
+    ''
+    # Compression is implemented in the same derivation as opposed to in a
+    # separate derivation to allow users to save disk space. Disk images are
+    # already very space intensive so we want to allow users to mitigate this.
+    + lib.optionalString compression.enable ''
+      for f in ${baseName}*; do
+        echo "Compressing $f with ${compression.algorithm}..."
+        # Keep the original file when compressing and only delete it afterwards
+        ${compressionCommand} $f && rm $f
+      done
+    ''
+    + ''
+      mv -v repart-output.json ${baseName}* $out
+
+      runHook postInstall
+    '';
+
+    passthru = {
+      inherit amendRepartDefinitions;
+    };
+  }
+)
diff --git a/nixos/modules/image/repart-image.nix b/nixos/modules/image/repart-image.nix
deleted file mode 100644
index 9b4447b18816..000000000000
--- a/nixos/modules/image/repart-image.nix
+++ /dev/null
@@ -1,240 +0,0 @@
-# This is an expression meant to be called from `./repart.nix`, it is NOT a
-# NixOS module that can be imported.
-
-{
-  lib,
-  stdenvNoCC,
-  runCommand,
-  python3,
-  black,
-  ruff,
-  mypy,
-  systemd,
-  fakeroot,
-  util-linux,
-
-  # filesystem tools
-  dosfstools,
-  mtools,
-  e2fsprogs,
-  squashfsTools,
-  erofs-utils,
-  btrfs-progs,
-  xfsprogs,
-
-  # compression tools
-  zstd,
-  xz,
-  zeekstd,
-
-  # arguments
-  name,
-  version,
-  baseName,
-  compression,
-  fileSystems,
-  finalPartitions,
-  split,
-  seed,
-  definitionsDirectory,
-  imageSize ? "auto",
-  sectorSize,
-  mkfsEnv ? { },
-  createEmpty ? true,
-}:
-
-let
-  systemdArch =
-    let
-      inherit (stdenvNoCC) hostPlatform;
-    in
-    if hostPlatform.isAarch32 then
-      "arm"
-    else if hostPlatform.isAarch64 then
-      "arm64"
-    else if hostPlatform.isx86_32 then
-      "x86"
-    else if hostPlatform.isx86_64 then
-      "x86-64"
-    else if hostPlatform.isMips32 then
-      "mips-le"
-    else if hostPlatform.isMips64 then
-      "mips64-le"
-    else if hostPlatform.isPower then
-      "ppc"
-    else if hostPlatform.isPower64 then
-      "ppc64"
-    else if hostPlatform.isRiscV32 then
-      "riscv32"
-    else if hostPlatform.isRiscV64 then
-      "riscv64"
-    else if hostPlatform.isS390 then
-      "s390"
-    else if hostPlatform.isS390x then
-      "s390x"
-    else if hostPlatform.isLoongArch64 then
-      "loongarch64"
-    else if hostPlatform.isAlpha then
-      "alpha"
-    else
-      hostPlatform.parsed.cpu.name;
-
-  amendRepartDefinitions =
-    runCommand "amend-repart-definitions.py"
-      {
-        # TODO: ruff does not splice properly in nativeBuildInputs
-        depsBuildBuild = [ ruff ];
-        nativeBuildInputs = [
-          python3
-          black
-          mypy
-        ];
-      }
-      ''
-        install ${./amend-repart-definitions.py} $out
-        patchShebangs --build $out
-
-        black --check --diff $out
-        ruff check --line-length 88 $out
-        mypy --strict $out
-      '';
-
-  fileSystemToolMapping = {
-    "vfat" = [
-      dosfstools
-      mtools
-    ];
-    "ext4" = [ e2fsprogs.bin ];
-    "squashfs" = [ squashfsTools ];
-    "erofs" = [ erofs-utils ];
-    "btrfs" = [ btrfs-progs ];
-    "xfs" = [ xfsprogs ];
-    "swap" = [ util-linux ];
-  };
-
-  fileSystemTools = builtins.concatMap (f: fileSystemToolMapping."${f}") fileSystems;
-
-  compressionPkg =
-    {
-      "zstd" = zstd;
-      "xz" = xz;
-      "zstd-seekable" = zeekstd;
-    }
-    ."${compression.algorithm}";
-
-  compressionCommand =
-    {
-      "zstd" = "zstd --no-progress --threads=$NIX_BUILD_CORES -${toString compression.level}";
-      "xz" = "xz --keep --verbose --threads=$NIX_BUILD_CORES -${toString compression.level}";
-      "zstd-seekable" =
-        "zeekstd --no-progress --frame-size 2M --compression-level ${toString compression.level}";
-    }
-    ."${compression.algorithm}";
-in
-stdenvNoCC.mkDerivation (
-  finalAttrs:
-  (
-    if (version != null) then
-      {
-        pname = name;
-        inherit version;
-      }
-    else
-      { inherit name; }
-  )
-  // {
-    __structuredAttrs = true;
-
-    # the image will be self-contained so we can drop references
-    # to the closure that was used to build it
-    unsafeDiscardReferences.out = true;
-
-    nativeBuildInputs = [
-      systemd
-      util-linux
-      fakeroot
-    ]
-    ++ lib.optionals (compression.enable) [
-      compressionPkg
-    ]
-    ++ fileSystemTools;
-
-    env = mkfsEnv;
-
-    inherit finalPartitions definitionsDirectory;
-
-    partitionsJSON = builtins.toJSON finalAttrs.finalPartitions;
-
-    # relative path to the repart definitions that are read by systemd-repart
-    finalRepartDefinitions = "repart.d";
-
-    systemdRepartFlags = [
-      "--architecture=${systemdArch}"
-      "--dry-run=no"
-      "--size=${imageSize}"
-      "--definitions=${finalAttrs.finalRepartDefinitions}"
-      "--split=${lib.boolToString split}"
-      "--json=pretty"
-    ]
-    ++ lib.optionals (seed != null) [
-      "--seed=${seed}"
-    ]
-    ++ lib.optionals createEmpty [
-      "--empty=create"
-    ]
-    ++ lib.optionals (sectorSize != null) [
-      "--sector-size=${toString sectorSize}"
-    ];
-
-    dontUnpack = true;
-    dontConfigure = true;
-    dontFixup = true;
-    doCheck = false;
-
-    patchPhase = ''
-      runHook prePatch
-
-      amendedRepartDefinitionsDir=$(${amendRepartDefinitions} <(echo "$partitionsJSON") $definitionsDirectory)
-      ln -vs $amendedRepartDefinitionsDir $finalRepartDefinitions
-
-      runHook postPatch
-    '';
-
-    buildPhase = ''
-      runHook preBuild
-
-      echo "Building image with systemd-repart..."
-      unshare --map-root-user fakeroot systemd-repart \
-        ''${systemdRepartFlags[@]} \
-        ${baseName}.raw \
-        | tee repart-output.json
-
-      runHook postBuild
-    '';
-
-    installPhase = ''
-      runHook preInstall
-
-      mkdir -p $out
-    ''
-    # Compression is implemented in the same derivation as opposed to in a
-    # separate derivation to allow users to save disk space. Disk images are
-    # already very space intensive so we want to allow users to mitigate this.
-    + lib.optionalString compression.enable ''
-      for f in ${baseName}*; do
-        echo "Compressing $f with ${compression.algorithm}..."
-        # Keep the original file when compressing and only delete it afterwards
-        ${compressionCommand} $f && rm $f
-      done
-    ''
-    + ''
-      mv -v repart-output.json ${baseName}* $out
-
-      runHook postInstall
-    '';
-
-    passthru = {
-      inherit amendRepartDefinitions;
-    };
-  }
-)
diff --git a/nixos/modules/image/repart.nix b/nixos/modules/image/repart.nix
index 89df11be7337..61a36bfb5127 100644
--- a/nixos/modules/image/repart.nix
+++ b/nixos/modules/image/repart.nix
@@ -378,7 +378,7 @@ in
             );
 
             mkfsEnv = mkfsOptionsToEnv cfg.mkfsOptions;
-            val = pkgs.callPackage ./repart-image.nix {
+            val = pkgs.callPackage ./build-repart-image.nix {
               systemd = cfg.package;
               inherit (config.image) baseName;
               inherit (cfg)
