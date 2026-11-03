From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] apptainer: initialise by-name package.nix from singularity/generic.nix
Date: Tue, 03 Nov 2026 00:15:20 +0000
Message-ID: <582485.patch.628cab405b3a@nixpkgs.nixlore.dev>
In-Reply-To: <582485@nixpkgs.nixlore.dev>
References: <582485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582485/commits/628cab405b3abd2e86d96893c86e2c131219bc7f
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../0001-ldCache-patch-for-driverLink.patch   |  84 -----
 .../virtualization/singularity/generic.nix    | 350 ------------------
 .../0001-ldCache-patch-for-driverLink.patch   |  84 +++++
 pkgs/by-name/ap/apptainer/package.nix         | 350 ++++++++++++++++++
 4 files changed, 434 insertions(+), 434 deletions(-)
 delete mode 100644 pkgs/applications/virtualization/singularity/apptainer/0001-ldCache-patch-for-driverLink.patch
 delete mode 100644 pkgs/applications/virtualization/singularity/generic.nix
 create mode 100644 pkgs/by-name/ap/apptainer/0001-ldCache-patch-for-driverLink.patch
 create mode 100644 pkgs/by-name/ap/apptainer/package.nix

diff --git a/pkgs/applications/virtualization/singularity/apptainer/0001-ldCache-patch-for-driverLink.patch b/pkgs/applications/virtualization/singularity/apptainer/0001-ldCache-patch-for-driverLink.patch
deleted file mode 100644
index c931894bc21f..000000000000
--- a/pkgs/applications/virtualization/singularity/apptainer/0001-ldCache-patch-for-driverLink.patch
+++ /dev/null
@@ -1,84 +0,0 @@
-From 783ec26c0d83013baf04579a6a415d7f8776ac93 Mon Sep 17 00:00:00 2001
-From: Someone Serge <sergei.kozlukov@aalto.fi>
-Date: Sun, 7 Jan 2024 11:48:24 +0000
-Subject: [PATCH] ldCache(): patch for @driverLink@
-
----
- internal/pkg/util/paths/resolve.go | 41 +++++++++++++++++++++++++++---
- 1 file changed, 38 insertions(+), 3 deletions(-)
-
-diff --git a/internal/pkg/util/paths/resolve.go b/internal/pkg/util/paths/resolve.go
-index db45d9db1..9d0110b6b 100644
---- a/internal/pkg/util/paths/resolve.go
-+++ b/internal/pkg/util/paths/resolve.go
-@@ -14,6 +14,7 @@ import (
- 	"fmt"
- 	"os"
- 	"os/exec"
-+	"path"
- 	"path/filepath"
- 	"regexp"
- 	"strings"
-@@ -154,14 +155,49 @@ func Resolve(fileList []string) ([]string, []string, error) {
- // lists three variants of libEGL.so.1 that are in different locations, we only
- // report the first, highest priority, variant.
- func ldCache() (map[string]string, error) {
-+    driverDirs := strings.Split("@driverLink@/lib", ":")
-+    if machine, err := elfMachine(); err == nil && machine == elf.EM_386 {
-+        driverDirs = strings.Split("@driverLink@-32/lib", ":")
-+    }
-+
-+    soPattern, err := regexp.Compile(`[^\s]+\.so(\.\d+(\.\d+(\.\d+)?)?)?$`)
-+    if err != nil {
-+		return nil, fmt.Errorf("could not compile ldconfig regexp: %v", err)
-+    }
-+
-+	ldCache := make(map[string]string)
-+    for _, dirPath := range driverDirs {
-+        dir, err := os.Open(dirPath)
-+        if err != nil {
-+            /* Maybe we're not running under NixOS */
-+            continue
-+        }
-+        files, err := dir.ReadDir(-1)
-+        if err != nil {
-+            continue
-+        }
-+        for _, f := range files {
-+            if !soPattern.MatchString(f.Name()) {
-+                continue
-+            }
-+            libName := f.Name()
-+            libPath := path.Join(dirPath, f.Name())
-+			if _, ok := ldCache[libName]; !ok {
-+				ldCache[libName] = libPath
-+			}
-+        }
-+    }
-+
- 	// walk through the ldconfig output and add entries which contain the filenames
- 	// returned by nvidia-container-cli OR the nvliblist.conf file contents
- 	ldconfig, err := bin.FindBin("ldconfig")
--	if err != nil {
-+	if err != nil && len(ldCache) == 0 {
-+        // Note that missing ldconfig is only an "error" as long
-+        // as there's no driverLink
- 		return nil, err
- 	}
- 	out, err := exec.Command(ldconfig, "-p").Output()
--	if err != nil {
-+	if err != nil && len(ldCache) == 0 {
- 		return nil, fmt.Errorf("could not execute ldconfig: %v", err)
- 	}
- 
-@@ -173,7 +209,6 @@ func ldCache() (map[string]string, error) {
- 	}
- 
- 	// store library name with associated path
--	ldCache := make(map[string]string)
- 	for _, match := range r.FindAllSubmatch(out, -1) {
- 		if match != nil {
- 			// libName is the "libnvidia-ml.so.1" (from the above example)
--- 
-2.42.0
-
diff --git a/pkgs/applications/virtualization/singularity/generic.nix b/pkgs/applications/virtualization/singularity/generic.nix
deleted file mode 100644
index 3cff64e4c14d..000000000000
--- a/pkgs/applications/virtualization/singularity/generic.nix
+++ /dev/null
@@ -1,350 +0,0 @@
-# Configurations that should only be overridden by
-# overrideAttrs
-{
-  pname,
-  version,
-  src,
-  projectName, # "apptainer" or "singularity"
-  vendorHash ? null,
-  deleteVendor ? false,
-  proxyVendor ? false,
-  extraConfigureFlags ? [ ],
-  extraDescription ? "",
-  extraMeta ? { },
-}:
-{
-  lib,
-  buildGoModule,
-  replaceVars,
-  # Native build inputs
-  addDriverRunpath,
-  makeWrapper,
-  pkg-config,
-  util-linux,
-  which,
-  # Build inputs
-  bash,
-  callPackage,
-  conmon,
-  coreutils,
-  cryptsetup,
-  e2fsprogs,
-  fakeroot,
-  fuse2fs ? e2fsprogs.fuse2fs,
-  go,
-  gpgme,
-  libseccomp,
-  libuuid,
-  mount,
-  versionCheckHook,
-  # This is for nvidia-container-cli
-  nvidia-docker,
-  openssl,
-  squashfs-tools,
-  squashfuse,
-  # Test dependencies
-  singularity-tools,
-  cowsay,
-  hello,
-  # Overridable configurations
-  enableNvidiaContainerCli ? true,
-  # --nvccli currently requires extra privileges:
-  # https://github.com/apptainer/apptainer/issues/1893#issuecomment-1881240800
-  forceNvcCli ? false,
-  # Compile with seccomp support
-  # SingularityCE 3.10.0 and above requires explicit --without-seccomp when libseccomp is not available.
-  enableSeccomp ? true,
-  # Whether the configure script treat SUID support as default
-  # When equal to enableSuid, it suppress the --with-suid / --without-suid build flag
-  # It can be set to `null` to always pass either --with-suid or --without-suided
-  # Type: null or boolean
-  defaultToSuid ? true,
-  # Whether to compile with SUID support
-  enableSuid ? false,
-  starterSuidPath ? null,
-  # Extra system-wide /**/bin paths to prefix,
-  # useful to specify directories containing binaries with SUID bit set.
-  # The paths take higher precedence over the FHS system PATH specified
-  # inside the upstream source code.
-  # Include "/run/wrappers/bin" by default for the convenience of NixOS users.
-  systemBinPaths ? [ "/run/wrappers/bin" ],
-  # External LOCALSTATEDIR
-  externalLocalStateDir ? null,
-  # Remove the symlinks to `singularity*` when projectName != "singularity"
-  removeCompat ? false,
-  # The defaultPath values to substitute in each source files.
-  #
-  # `defaultPath` are PATH variables hard-coded inside Apptainer/Singularity
-  # binaries to search for third-party utilities, as a hardening for
-  # `$out/bin/starter-suid`.
-  #
-  # The upstream provided values are suitable for FHS-conformant environment.
-  # We substitute them and insert Nixpkgs-specific values.
-  #
-  # Example:
-  # {
-  #   "path/to/source/file1" = [ "<originalDefaultPath11>" "<originalDefaultPath12>" ... ];
-  # }
-  sourceFilesWithDefaultPaths ? { },
-}:
-
-let
-  addShellDoubleQuotes = s: lib.escapeShellArg ''"'' + s + lib.escapeShellArg ''"'';
-in
-(buildGoModule {
-  inherit pname version src;
-
-  patches = lib.optionals (projectName == "apptainer") [
-    (replaceVars ./apptainer/0001-ldCache-patch-for-driverLink.patch {
-      inherit (addDriverRunpath) driverLink;
-    })
-  ];
-
-  # Override vendorHash with the output got from
-  # nix-prefetch -E "{ sha256 }: ((import ./. { }).apptainer.override { vendorHash = sha256; }).goModules"
-  # or with `null` when using vendored source tarball.
-  inherit vendorHash deleteVendor proxyVendor;
-
-  # go is used to compile extensions when building container images
-  allowGoReference = true;
-
-  __structuredAttrs = true;
-
-  passthru = {
-    inherit
-      enableSeccomp
-      enableSuid
-      externalLocalStateDir
-      projectName
-      removeCompat
-      starterSuidPath
-      ;
-  };
-
-  nativeBuildInputs = [
-    makeWrapper
-    pkg-config
-    util-linux
-    which
-  ];
-
-  # Search inside the project sources
-  # and see the `control` file of the Debian package from upstream repos
-  # for build-time dependencies and run-time utilities
-  # apptainer/apptainer: https://github.com/apptainer/apptainer/blob/main/dist/debian/control
-  # sylabs/singularity: https://github.com/sylabs/singularity/blob/main/debian/control
-
-  buildInputs = [
-    bash # To patch /bin/sh shebangs.
-    conmon
-    cryptsetup
-    gpgme
-    libuuid
-    openssl
-    squashfs-tools # Required at build time by SingularityCE
-  ]
-  # Optional dependencies.
-  # Formatting: Optional dependencies are likely to increase.
-  # Don't squash them into the same line.
-  ++ lib.optional enableNvidiaContainerCli nvidia-docker
-  ++ lib.optional enableSeccomp libseccomp;
-
-  configureScript = "./mconfig";
-
-  configureFlags = [
-    "--localstatedir=${
-      if externalLocalStateDir != null then externalLocalStateDir else "${placeholder "out"}/var/lib"
-    }"
-    "--runstatedir=/var/run"
-  ]
-  ++ lib.optional (!enableSeccomp) "--without-seccomp"
-  ++ lib.optional (enableSuid != defaultToSuid) (
-    if enableSuid then "--with-suid" else "--without-suid"
-  )
-  ++ extraConfigureFlags;
-
-  # causes redefinition of _FORTIFY_SOURCE
-  hardeningDisable = [ "fortify3" ];
-
-  # Packages to provide fallback bin paths
-  # to the Apptainer/Singularity container runtime default PATHs.
-  # Override with `<pkg>.overrideAttrs`.
-  defaultPathInputs = [
-    bash
-    coreutils
-    cryptsetup # cryptsetup
-    fakeroot
-    fuse2fs # Mount ext3 filesystems
-    go
-    mount # mount
-    squashfs-tools # mksquashfs unsquashfs # Make / unpack squashfs image
-    squashfuse # squashfuse_ll squashfuse # Mount (without unpacking) a squashfs image without privileges
-  ]
-  ++ lib.optional enableNvidiaContainerCli nvidia-docker;
-
-  postPatch = ''
-    if [[ ! -e .git || ! -e VERSION ]]; then
-      echo "${version}" > VERSION
-    fi
-
-    # Patch shebangs for script run during build
-    patchShebangs --build "$configureScript" makeit e2e scripts mlocal/scripts
-
-    # Patching the hard-coded defaultPath by prefixing the packages in defaultPathInputs
-    ${lib.concatMapAttrsStringSep "\n" (fileName: originalDefaultPaths: ''
-      substituteInPlace ${lib.escapeShellArg fileName} \
-        ${lib.concatMapStringsSep " \\\n  " (
-          originalDefaultPath:
-          lib.concatStringsSep " " [
-            "--replace-fail"
-            (addShellDoubleQuotes (lib.escapeShellArg originalDefaultPath))
-            (addShellDoubleQuotes "$systemDefaultPath\${systemDefaultPath:+:}${lib.escapeShellArg originalDefaultPath}\${inputsDefaultPath:+:}$inputsDefaultPath")
-          ]
-        ) originalDefaultPaths}
-    '') sourceFilesWithDefaultPaths}
-  '';
-
-  postConfigure = ''
-    # set to empty if unset
-    : ''${configureFlags=}
-
-    $configureScript -V ${version} "''${prefixKey:---prefix=}$prefix" "''${configureFlags[@]}"
-  '';
-
-  buildPhase = ''
-    runHook preBuild
-    make -C builddir -j"$NIX_BUILD_CORES"
-    runHook postBuild
-  '';
-
-  installPhase = ''
-    runHook preInstall
-    make -C builddir install LOCALSTATEDIR="$out/var/lib"
-    runHook postInstall
-  '';
-
-  postFixup = ''
-    substituteInPlace "$out/bin/run-singularity" \
-      --replace-fail "/usr/bin/env ${projectName}" "$out/bin/${projectName}"
-
-    # Respect PATH from the environment/the user.
-    # Fallback to bin paths provided by Nixpkgs packages.
-    wrapProgram "$out/bin/${projectName}" \
-      --suffix PATH : "$systemDefaultPath" \
-      --suffix PATH : "$inputsDefaultPath"
-
-    # Make changes in the config file
-    ${lib.optionalString forceNvcCli ''
-      substituteInPlace "$out/etc/${projectName}/${projectName}.conf" \
-        --replace-fail "use nvidia-container-cli = no" "use nvidia-container-cli = yes"
-    ''}
-    ${lib.optionalString (enableNvidiaContainerCli && projectName == "singularity") ''
-      substituteInPlace "$out/etc/${projectName}/${projectName}.conf" \
-        --replace-fail "# nvidia-container-cli path =" "nvidia-container-cli path = ${nvidia-docker}/bin/nvidia-container-cli"
-    ''}
-    ${lib.optionalString (removeCompat && (projectName != "singularity")) ''
-      unlink "$out/bin/singularity"
-      for file in "$out"/share/man/man?/singularity*.gz; do
-        if [[ -L "$file" ]]; then
-          unlink "$file"
-        fi
-      done
-      for file in "$out"/share/*-completion/completions/singularity; do
-        if [[ -e "$file" ]]
-        rm "$file"
-      done
-    ''}
-    ${lib.optionalString enableSuid (
-      lib.warnIf (starterSuidPath == null)
-        "${projectName}: Null starterSuidPath when enableSuid produces non-SUID-ed starter-suid and run-time permission denial."
-        ''
-          chmod +x $out/libexec/${projectName}/bin/starter-suid
-        ''
-    )}
-    ${lib.optionalString (enableSuid && (starterSuidPath != null)) ''
-      mv "$out"/libexec/${projectName}/bin/starter-suid{,.orig}
-      ln -s ${lib.escapeShellArg starterSuidPath} "$out/libexec/${projectName}/bin/starter-suid"
-    ''}
-  '';
-
-  nativeInstallCheckInputs = [
-    versionCheckHook
-  ];
-  versionCheckProgram = "${placeholder "out"}/bin/${projectName}";
-  doInstallCheck = true;
-
-  meta = {
-    description = "Application containers for linux" + extraDescription;
-    longDescription = ''
-      Singularity (the upstream) renamed themselves to Apptainer
-      to distinguish themselves from a fork made by Sylabs Inc.. See
-
-      https://sylabs.io/2021/05/singularity-community-edition
-      https://apptainer.org/news/community-announcement-20211130
-    '';
-    license = lib.licenses.bsd3;
-    platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [
-      jbedo
-      ShamrockLee
-    ];
-    mainProgram = projectName;
-  }
-  // extraMeta;
-}).overrideAttrs
-  (
-    finalAttrs: prevAttrs: {
-      systemDefaultPath = lib.concatStringsSep ":" systemBinPaths;
-      inputsDefaultPath = lib.makeBinPath finalAttrs.defaultPathInputs;
-      passthru = prevAttrs.passthru or { } // {
-        inherit sourceFilesWithDefaultPaths;
-        tests = {
-          image-hello-cowsay = singularity-tools.buildImage {
-            name = "hello-cowsay";
-            contents = [
-              hello
-              cowsay
-            ];
-            # mksquashfs scales its memory requirement with the number of
-            # processors (all host CPUs by default). Give the build VM enough
-            # memory to cope with high core-count builders.
-            memSize = 4096;
-            singularity = finalAttrs.finalPackage;
-          };
-        };
-        gpuChecks = lib.optionalAttrs (projectName == "apptainer") {
-          # Should be in tests, but Ofborg would skip image-hello-cowsay because
-          # saxpy is unfree.
-          image-saxpy = callPackage (
-            { singularity-tools, cudaPackages }:
-            singularity-tools.buildImage {
-              name = "saxpy";
-              contents = [ cudaPackages.saxpy ];
-              memSize = 2048;
-              diskSize = 2048;
-              singularity = finalAttrs.finalPackage;
-            }
-          ) { };
-          saxpy = callPackage (
-            { runCommand, writeShellScriptBin }:
-            let
-              unwrapped = writeShellScriptBin "apptainer-cuda-saxpy" ''
-                ${lib.getExe finalAttrs.finalPackage} exec --nv $@ ${finalAttrs.passthru.gpuChecks.image-saxpy} saxpy
-              '';
-            in
-            runCommand "run-apptainer-cuda-saxpy"
-              {
-                requiredSystemFeatures = [ "cuda" ];
-                nativeBuildInputs = [ unwrapped ];
-                passthru = {
-                  inherit unwrapped;
-                };
-              }
-              ''
-                apptainer-cuda-saxpy
-              ''
-          ) { };
-        };
-      };
-    }
-  )
diff --git a/pkgs/by-name/ap/apptainer/0001-ldCache-patch-for-driverLink.patch b/pkgs/by-name/ap/apptainer/0001-ldCache-patch-for-driverLink.patch
new file mode 100644
index 000000000000..c931894bc21f
--- /dev/null
+++ b/pkgs/by-name/ap/apptainer/0001-ldCache-patch-for-driverLink.patch
@@ -0,0 +1,84 @@
+From 783ec26c0d83013baf04579a6a415d7f8776ac93 Mon Sep 17 00:00:00 2001
+From: Someone Serge <sergei.kozlukov@aalto.fi>
+Date: Sun, 7 Jan 2024 11:48:24 +0000
+Subject: [PATCH] ldCache(): patch for @driverLink@
+
+---
+ internal/pkg/util/paths/resolve.go | 41 +++++++++++++++++++++++++++---
+ 1 file changed, 38 insertions(+), 3 deletions(-)
+
+diff --git a/internal/pkg/util/paths/resolve.go b/internal/pkg/util/paths/resolve.go
+index db45d9db1..9d0110b6b 100644
+--- a/internal/pkg/util/paths/resolve.go
++++ b/internal/pkg/util/paths/resolve.go
+@@ -14,6 +14,7 @@ import (
+ 	"fmt"
+ 	"os"
+ 	"os/exec"
++	"path"
+ 	"path/filepath"
+ 	"regexp"
+ 	"strings"
+@@ -154,14 +155,49 @@ func Resolve(fileList []string) ([]string, []string, error) {
+ // lists three variants of libEGL.so.1 that are in different locations, we only
+ // report the first, highest priority, variant.
+ func ldCache() (map[string]string, error) {
++    driverDirs := strings.Split("@driverLink@/lib", ":")
++    if machine, err := elfMachine(); err == nil && machine == elf.EM_386 {
++        driverDirs = strings.Split("@driverLink@-32/lib", ":")
++    }
++
++    soPattern, err := regexp.Compile(`[^\s]+\.so(\.\d+(\.\d+(\.\d+)?)?)?$`)
++    if err != nil {
++		return nil, fmt.Errorf("could not compile ldconfig regexp: %v", err)
++    }
++
++	ldCache := make(map[string]string)
++    for _, dirPath := range driverDirs {
++        dir, err := os.Open(dirPath)
++        if err != nil {
++            /* Maybe we're not running under NixOS */
++            continue
++        }
++        files, err := dir.ReadDir(-1)
++        if err != nil {
++            continue
++        }
++        for _, f := range files {
++            if !soPattern.MatchString(f.Name()) {
++                continue
++            }
++            libName := f.Name()
++            libPath := path.Join(dirPath, f.Name())
++			if _, ok := ldCache[libName]; !ok {
++				ldCache[libName] = libPath
++			}
++        }
++    }
++
+ 	// walk through the ldconfig output and add entries which contain the filenames
+ 	// returned by nvidia-container-cli OR the nvliblist.conf file contents
+ 	ldconfig, err := bin.FindBin("ldconfig")
+-	if err != nil {
++	if err != nil && len(ldCache) == 0 {
++        // Note that missing ldconfig is only an "error" as long
++        // as there's no driverLink
+ 		return nil, err
+ 	}
+ 	out, err := exec.Command(ldconfig, "-p").Output()
+-	if err != nil {
++	if err != nil && len(ldCache) == 0 {
+ 		return nil, fmt.Errorf("could not execute ldconfig: %v", err)
+ 	}
+ 
+@@ -173,7 +209,6 @@ func ldCache() (map[string]string, error) {
+ 	}
+ 
+ 	// store library name with associated path
+-	ldCache := make(map[string]string)
+ 	for _, match := range r.FindAllSubmatch(out, -1) {
+ 		if match != nil {
+ 			// libName is the "libnvidia-ml.so.1" (from the above example)
+-- 
+2.42.0
+
diff --git a/pkgs/by-name/ap/apptainer/package.nix b/pkgs/by-name/ap/apptainer/package.nix
new file mode 100644
index 000000000000..3cff64e4c14d
--- /dev/null
+++ b/pkgs/by-name/ap/apptainer/package.nix
@@ -0,0 +1,350 @@
+# Configurations that should only be overridden by
+# overrideAttrs
+{
+  pname,
+  version,
+  src,
+  projectName, # "apptainer" or "singularity"
+  vendorHash ? null,
+  deleteVendor ? false,
+  proxyVendor ? false,
+  extraConfigureFlags ? [ ],
+  extraDescription ? "",
+  extraMeta ? { },
+}:
+{
+  lib,
+  buildGoModule,
+  replaceVars,
+  # Native build inputs
+  addDriverRunpath,
+  makeWrapper,
+  pkg-config,
+  util-linux,
+  which,
+  # Build inputs
+  bash,
+  callPackage,
+  conmon,
+  coreutils,
+  cryptsetup,
+  e2fsprogs,
+  fakeroot,
+  fuse2fs ? e2fsprogs.fuse2fs,
+  go,
+  gpgme,
+  libseccomp,
+  libuuid,
+  mount,
+  versionCheckHook,
+  # This is for nvidia-container-cli
+  nvidia-docker,
+  openssl,
+  squashfs-tools,
+  squashfuse,
+  # Test dependencies
+  singularity-tools,
+  cowsay,
+  hello,
+  # Overridable configurations
+  enableNvidiaContainerCli ? true,
+  # --nvccli currently requires extra privileges:
+  # https://github.com/apptainer/apptainer/issues/1893#issuecomment-1881240800
+  forceNvcCli ? false,
+  # Compile with seccomp support
+  # SingularityCE 3.10.0 and above requires explicit --without-seccomp when libseccomp is not available.
+  enableSeccomp ? true,
+  # Whether the configure script treat SUID support as default
+  # When equal to enableSuid, it suppress the --with-suid / --without-suid build flag
+  # It can be set to `null` to always pass either --with-suid or --without-suided
+  # Type: null or boolean
+  defaultToSuid ? true,
+  # Whether to compile with SUID support
+  enableSuid ? false,
+  starterSuidPath ? null,
+  # Extra system-wide /**/bin paths to prefix,
+  # useful to specify directories containing binaries with SUID bit set.
+  # The paths take higher precedence over the FHS system PATH specified
+  # inside the upstream source code.
+  # Include "/run/wrappers/bin" by default for the convenience of NixOS users.
+  systemBinPaths ? [ "/run/wrappers/bin" ],
+  # External LOCALSTATEDIR
+  externalLocalStateDir ? null,
+  # Remove the symlinks to `singularity*` when projectName != "singularity"
+  removeCompat ? false,
+  # The defaultPath values to substitute in each source files.
+  #
+  # `defaultPath` are PATH variables hard-coded inside Apptainer/Singularity
+  # binaries to search for third-party utilities, as a hardening for
+  # `$out/bin/starter-suid`.
+  #
+  # The upstream provided values are suitable for FHS-conformant environment.
+  # We substitute them and insert Nixpkgs-specific values.
+  #
+  # Example:
+  # {
+  #   "path/to/source/file1" = [ "<originalDefaultPath11>" "<originalDefaultPath12>" ... ];
+  # }
+  sourceFilesWithDefaultPaths ? { },
+}:
+
+let
+  addShellDoubleQuotes = s: lib.escapeShellArg ''"'' + s + lib.escapeShellArg ''"'';
+in
+(buildGoModule {
+  inherit pname version src;
+
+  patches = lib.optionals (projectName == "apptainer") [
+    (replaceVars ./apptainer/0001-ldCache-patch-for-driverLink.patch {
+      inherit (addDriverRunpath) driverLink;
+    })
+  ];
+
+  # Override vendorHash with the output got from
+  # nix-prefetch -E "{ sha256 }: ((import ./. { }).apptainer.override { vendorHash = sha256; }).goModules"
+  # or with `null` when using vendored source tarball.
+  inherit vendorHash deleteVendor proxyVendor;
+
+  # go is used to compile extensions when building container images
+  allowGoReference = true;
+
+  __structuredAttrs = true;
+
+  passthru = {
+    inherit
+      enableSeccomp
+      enableSuid
+      externalLocalStateDir
+      projectName
+      removeCompat
+      starterSuidPath
+      ;
+  };
+
+  nativeBuildInputs = [
+    makeWrapper
+    pkg-config
+    util-linux
+    which
+  ];
+
+  # Search inside the project sources
+  # and see the `control` file of the Debian package from upstream repos
+  # for build-time dependencies and run-time utilities
+  # apptainer/apptainer: https://github.com/apptainer/apptainer/blob/main/dist/debian/control
+  # sylabs/singularity: https://github.com/sylabs/singularity/blob/main/debian/control
+
+  buildInputs = [
+    bash # To patch /bin/sh shebangs.
+    conmon
+    cryptsetup
+    gpgme
+    libuuid
+    openssl
+    squashfs-tools # Required at build time by SingularityCE
+  ]
+  # Optional dependencies.
+  # Formatting: Optional dependencies are likely to increase.
+  # Don't squash them into the same line.
+  ++ lib.optional enableNvidiaContainerCli nvidia-docker
+  ++ lib.optional enableSeccomp libseccomp;
+
+  configureScript = "./mconfig";
+
+  configureFlags = [
+    "--localstatedir=${
+      if externalLocalStateDir != null then externalLocalStateDir else "${placeholder "out"}/var/lib"
+    }"
+    "--runstatedir=/var/run"
+  ]
+  ++ lib.optional (!enableSeccomp) "--without-seccomp"
+  ++ lib.optional (enableSuid != defaultToSuid) (
+    if enableSuid then "--with-suid" else "--without-suid"
+  )
+  ++ extraConfigureFlags;
+
+  # causes redefinition of _FORTIFY_SOURCE
+  hardeningDisable = [ "fortify3" ];
+
+  # Packages to provide fallback bin paths
+  # to the Apptainer/Singularity container runtime default PATHs.
+  # Override with `<pkg>.overrideAttrs`.
+  defaultPathInputs = [
+    bash
+    coreutils
+    cryptsetup # cryptsetup
+    fakeroot
+    fuse2fs # Mount ext3 filesystems
+    go
+    mount # mount
+    squashfs-tools # mksquashfs unsquashfs # Make / unpack squashfs image
+    squashfuse # squashfuse_ll squashfuse # Mount (without unpacking) a squashfs image without privileges
+  ]
+  ++ lib.optional enableNvidiaContainerCli nvidia-docker;
+
+  postPatch = ''
+    if [[ ! -e .git || ! -e VERSION ]]; then
+      echo "${version}" > VERSION
+    fi
+
+    # Patch shebangs for script run during build
+    patchShebangs --build "$configureScript" makeit e2e scripts mlocal/scripts
+
+    # Patching the hard-coded defaultPath by prefixing the packages in defaultPathInputs
+    ${lib.concatMapAttrsStringSep "\n" (fileName: originalDefaultPaths: ''
+      substituteInPlace ${lib.escapeShellArg fileName} \
+        ${lib.concatMapStringsSep " \\\n  " (
+          originalDefaultPath:
+          lib.concatStringsSep " " [
+            "--replace-fail"
+            (addShellDoubleQuotes (lib.escapeShellArg originalDefaultPath))
+            (addShellDoubleQuotes "$systemDefaultPath\${systemDefaultPath:+:}${lib.escapeShellArg originalDefaultPath}\${inputsDefaultPath:+:}$inputsDefaultPath")
+          ]
+        ) originalDefaultPaths}
+    '') sourceFilesWithDefaultPaths}
+  '';
+
+  postConfigure = ''
+    # set to empty if unset
+    : ''${configureFlags=}
+
+    $configureScript -V ${version} "''${prefixKey:---prefix=}$prefix" "''${configureFlags[@]}"
+  '';
+
+  buildPhase = ''
+    runHook preBuild
+    make -C builddir -j"$NIX_BUILD_CORES"
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    make -C builddir install LOCALSTATEDIR="$out/var/lib"
+    runHook postInstall
+  '';
+
+  postFixup = ''
+    substituteInPlace "$out/bin/run-singularity" \
+      --replace-fail "/usr/bin/env ${projectName}" "$out/bin/${projectName}"
+
+    # Respect PATH from the environment/the user.
+    # Fallback to bin paths provided by Nixpkgs packages.
+    wrapProgram "$out/bin/${projectName}" \
+      --suffix PATH : "$systemDefaultPath" \
+      --suffix PATH : "$inputsDefaultPath"
+
+    # Make changes in the config file
+    ${lib.optionalString forceNvcCli ''
+      substituteInPlace "$out/etc/${projectName}/${projectName}.conf" \
+        --replace-fail "use nvidia-container-cli = no" "use nvidia-container-cli = yes"
+    ''}
+    ${lib.optionalString (enableNvidiaContainerCli && projectName == "singularity") ''
+      substituteInPlace "$out/etc/${projectName}/${projectName}.conf" \
+        --replace-fail "# nvidia-container-cli path =" "nvidia-container-cli path = ${nvidia-docker}/bin/nvidia-container-cli"
+    ''}
+    ${lib.optionalString (removeCompat && (projectName != "singularity")) ''
+      unlink "$out/bin/singularity"
+      for file in "$out"/share/man/man?/singularity*.gz; do
+        if [[ -L "$file" ]]; then
+          unlink "$file"
+        fi
+      done
+      for file in "$out"/share/*-completion/completions/singularity; do
+        if [[ -e "$file" ]]
+        rm "$file"
+      done
+    ''}
+    ${lib.optionalString enableSuid (
+      lib.warnIf (starterSuidPath == null)
+        "${projectName}: Null starterSuidPath when enableSuid produces non-SUID-ed starter-suid and run-time permission denial."
+        ''
+          chmod +x $out/libexec/${projectName}/bin/starter-suid
+        ''
+    )}
+    ${lib.optionalString (enableSuid && (starterSuidPath != null)) ''
+      mv "$out"/libexec/${projectName}/bin/starter-suid{,.orig}
+      ln -s ${lib.escapeShellArg starterSuidPath} "$out/libexec/${projectName}/bin/starter-suid"
+    ''}
+  '';
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  versionCheckProgram = "${placeholder "out"}/bin/${projectName}";
+  doInstallCheck = true;
+
+  meta = {
+    description = "Application containers for linux" + extraDescription;
+    longDescription = ''
+      Singularity (the upstream) renamed themselves to Apptainer
+      to distinguish themselves from a fork made by Sylabs Inc.. See
+
+      https://sylabs.io/2021/05/singularity-community-edition
+      https://apptainer.org/news/community-announcement-20211130
+    '';
+    license = lib.licenses.bsd3;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [
+      jbedo
+      ShamrockLee
+    ];
+    mainProgram = projectName;
+  }
+  // extraMeta;
+}).overrideAttrs
+  (
+    finalAttrs: prevAttrs: {
+      systemDefaultPath = lib.concatStringsSep ":" systemBinPaths;
+      inputsDefaultPath = lib.makeBinPath finalAttrs.defaultPathInputs;
+      passthru = prevAttrs.passthru or { } // {
+        inherit sourceFilesWithDefaultPaths;
+        tests = {
+          image-hello-cowsay = singularity-tools.buildImage {
+            name = "hello-cowsay";
+            contents = [
+              hello
+              cowsay
+            ];
+            # mksquashfs scales its memory requirement with the number of
+            # processors (all host CPUs by default). Give the build VM enough
+            # memory to cope with high core-count builders.
+            memSize = 4096;
+            singularity = finalAttrs.finalPackage;
+          };
+        };
+        gpuChecks = lib.optionalAttrs (projectName == "apptainer") {
+          # Should be in tests, but Ofborg would skip image-hello-cowsay because
+          # saxpy is unfree.
+          image-saxpy = callPackage (
+            { singularity-tools, cudaPackages }:
+            singularity-tools.buildImage {
+              name = "saxpy";
+              contents = [ cudaPackages.saxpy ];
+              memSize = 2048;
+              diskSize = 2048;
+              singularity = finalAttrs.finalPackage;
+            }
+          ) { };
+          saxpy = callPackage (
+            { runCommand, writeShellScriptBin }:
+            let
+              unwrapped = writeShellScriptBin "apptainer-cuda-saxpy" ''
+                ${lib.getExe finalAttrs.finalPackage} exec --nv $@ ${finalAttrs.passthru.gpuChecks.image-saxpy} saxpy
+              '';
+            in
+            runCommand "run-apptainer-cuda-saxpy"
+              {
+                requiredSystemFeatures = [ "cuda" ];
+                nativeBuildInputs = [ unwrapped ];
+                passthru = {
+                  inherit unwrapped;
+                };
+              }
+              ''
+                apptainer-cuda-saxpy
+              ''
+          ) { };
+        };
+      };
+    }
+  )
