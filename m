From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildah: migrate to by-name
Date: Mon, 10 Nov 2025 16:11:51 +0000
Message-ID: <460387.patch.ca5ee04c40a1@nixpkgs.nixlore.dev>
In-Reply-To: <460387@nixpkgs.nixlore.dev>
References: <460387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460387/commits/ca5ee04c40a119912673ccd274e76d22b2b9389f
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bu/buildah-unwrapped/package.nix | 86 +++++++++++++++++++
 pkgs/by-name/bu/buildah/package.nix           | 78 +++++++++++++++++
 pkgs/development/tools/buildah/default.nix    | 86 -------------------
 pkgs/development/tools/buildah/wrapper.nix    | 78 -----------------
 pkgs/top-level/all-packages.nix               |  3 -
 5 files changed, 164 insertions(+), 167 deletions(-)
 create mode 100644 pkgs/by-name/bu/buildah-unwrapped/package.nix
 create mode 100644 pkgs/by-name/bu/buildah/package.nix
 delete mode 100644 pkgs/development/tools/buildah/default.nix
 delete mode 100644 pkgs/development/tools/buildah/wrapper.nix

diff --git a/pkgs/by-name/bu/buildah-unwrapped/package.nix b/pkgs/by-name/bu/buildah-unwrapped/package.nix
new file mode 100644
index 000000000000..73dd15593abc
--- /dev/null
+++ b/pkgs/by-name/bu/buildah-unwrapped/package.nix
@@ -0,0 +1,86 @@
+{
+  lib,
+  stdenv,
+  buildGoModule,
+  fetchFromGitHub,
+  go-md2man,
+  installShellFiles,
+  pkg-config,
+  gpgme,
+  lvm2,
+  btrfs-progs,
+  libapparmor,
+  libselinux,
+  libseccomp,
+  versionCheckHook,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "buildah";
+  version = "1.42.0";
+
+  src = fetchFromGitHub {
+    owner = "containers";
+    repo = "buildah";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-40SYqPo4BUer0Mvw8ts8uPNAlfec8ma/TYRkvyFQczw=";
+  };
+
+  outputs = [
+    "out"
+    "man"
+  ];
+
+  vendorHash = null;
+
+  doCheck = false;
+
+  # /nix/store/.../bin/ld: internal/mkcw/embed/entrypoint_amd64.o: relocation R_X86_64_32S against `.rodata.1' can not be used when making a PIE object; recompile with -fPIE
+  hardeningDisable = [ "pie" ];
+
+  nativeBuildInputs = [
+    go-md2man
+    installShellFiles
+    pkg-config
+  ];
+
+  buildInputs = [
+    gpgme
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    btrfs-progs
+    libapparmor
+    libseccomp
+    libselinux
+    lvm2
+  ];
+
+  buildPhase = ''
+    runHook preBuild
+    patchShebangs .
+    make bin/buildah
+    make -C docs GOMD2MAN="go-md2man"
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm755 bin/buildah $out/bin/buildah
+    installShellCompletion --bash contrib/completions/bash/buildah
+    make -C docs install PREFIX="$man"
+    runHook postInstall
+  '';
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "--version";
+
+  meta = {
+    description = "Tool which facilitates building OCI images";
+    mainProgram = "buildah";
+    homepage = "https://buildah.io/";
+    changelog = "https://github.com/containers/buildah/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.asl20;
+    teams = [ lib.teams.podman ];
+  };
+})
diff --git a/pkgs/by-name/bu/buildah/package.nix b/pkgs/by-name/bu/buildah/package.nix
new file mode 100644
index 000000000000..12fd33a51480
--- /dev/null
+++ b/pkgs/by-name/bu/buildah/package.nix
@@ -0,0 +1,78 @@
+{
+  buildah-unwrapped,
+  runCommand,
+  makeBinaryWrapper,
+  symlinkJoin,
+  lib,
+  stdenv,
+  extraPackages ? [ ],
+  runc, # Default container runtime
+  crun, # Container runtime (default with cgroups v2 for podman/buildah)
+  conmon, # Container runtime monitor
+  slirp4netns, # User-mode networking for unprivileged namespaces
+  fuse-overlayfs, # CoW for images, much faster than default vfs
+  util-linuxMinimal, # nsenter
+  iptables,
+  aardvark-dns,
+  netavark,
+  passt,
+}:
+
+let
+  binPath = lib.makeBinPath (
+    [
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isLinux [
+      runc
+      crun
+      conmon
+      slirp4netns
+      fuse-overlayfs
+      util-linuxMinimal
+      iptables
+    ]
+    ++ extraPackages
+  );
+
+  helpersBin = symlinkJoin {
+    name = "${buildah-unwrapped.pname}-helper-binary-wrapper-${buildah-unwrapped.version}";
+
+    # this only works for some binaries, others may need to be added to `binPath` or in the modules
+    paths = [
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isLinux [
+      aardvark-dns
+      netavark
+      passt
+    ];
+  };
+
+in
+runCommand buildah-unwrapped.name
+  {
+    name = "${buildah-unwrapped.pname}-wrapper-${buildah-unwrapped.version}";
+    inherit (buildah-unwrapped) pname version passthru;
+
+    preferLocalBuild = true;
+
+    meta = removeAttrs buildah-unwrapped.meta [ "outputsToInstall" ];
+
+    outputs = [
+      "out"
+      "man"
+    ];
+
+    nativeBuildInputs = [
+      makeBinaryWrapper
+    ];
+
+  }
+  ''
+    ln -s ${buildah-unwrapped.man} $man
+
+    mkdir -p $out
+    ln -s ${buildah-unwrapped}/share $out/share
+    makeWrapper ${buildah-unwrapped}/bin/buildah $out/bin/buildah \
+      --set CONTAINERS_HELPER_BINARY_DIR ${helpersBin}/bin \
+      --prefix PATH : ${binPath}
+  ''
diff --git a/pkgs/development/tools/buildah/default.nix b/pkgs/development/tools/buildah/default.nix
deleted file mode 100644
index 73dd15593abc..000000000000
--- a/pkgs/development/tools/buildah/default.nix
+++ /dev/null
@@ -1,86 +0,0 @@
-{
-  lib,
-  stdenv,
-  buildGoModule,
-  fetchFromGitHub,
-  go-md2man,
-  installShellFiles,
-  pkg-config,
-  gpgme,
-  lvm2,
-  btrfs-progs,
-  libapparmor,
-  libselinux,
-  libseccomp,
-  versionCheckHook,
-}:
-
-buildGoModule (finalAttrs: {
-  pname = "buildah";
-  version = "1.42.0";
-
-  src = fetchFromGitHub {
-    owner = "containers";
-    repo = "buildah";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-40SYqPo4BUer0Mvw8ts8uPNAlfec8ma/TYRkvyFQczw=";
-  };
-
-  outputs = [
-    "out"
-    "man"
-  ];
-
-  vendorHash = null;
-
-  doCheck = false;
-
-  # /nix/store/.../bin/ld: internal/mkcw/embed/entrypoint_amd64.o: relocation R_X86_64_32S against `.rodata.1' can not be used when making a PIE object; recompile with -fPIE
-  hardeningDisable = [ "pie" ];
-
-  nativeBuildInputs = [
-    go-md2man
-    installShellFiles
-    pkg-config
-  ];
-
-  buildInputs = [
-    gpgme
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isLinux [
-    btrfs-progs
-    libapparmor
-    libseccomp
-    libselinux
-    lvm2
-  ];
-
-  buildPhase = ''
-    runHook preBuild
-    patchShebangs .
-    make bin/buildah
-    make -C docs GOMD2MAN="go-md2man"
-    runHook postBuild
-  '';
-
-  installPhase = ''
-    runHook preInstall
-    install -Dm755 bin/buildah $out/bin/buildah
-    installShellCompletion --bash contrib/completions/bash/buildah
-    make -C docs install PREFIX="$man"
-    runHook postInstall
-  '';
-
-  doInstallCheck = true;
-  nativeInstallCheckInputs = [ versionCheckHook ];
-  versionCheckProgramArg = "--version";
-
-  meta = {
-    description = "Tool which facilitates building OCI images";
-    mainProgram = "buildah";
-    homepage = "https://buildah.io/";
-    changelog = "https://github.com/containers/buildah/releases/tag/v${finalAttrs.version}";
-    license = lib.licenses.asl20;
-    teams = [ lib.teams.podman ];
-  };
-})
diff --git a/pkgs/development/tools/buildah/wrapper.nix b/pkgs/development/tools/buildah/wrapper.nix
deleted file mode 100644
index 12fd33a51480..000000000000
--- a/pkgs/development/tools/buildah/wrapper.nix
+++ /dev/null
@@ -1,78 +0,0 @@
-{
-  buildah-unwrapped,
-  runCommand,
-  makeBinaryWrapper,
-  symlinkJoin,
-  lib,
-  stdenv,
-  extraPackages ? [ ],
-  runc, # Default container runtime
-  crun, # Container runtime (default with cgroups v2 for podman/buildah)
-  conmon, # Container runtime monitor
-  slirp4netns, # User-mode networking for unprivileged namespaces
-  fuse-overlayfs, # CoW for images, much faster than default vfs
-  util-linuxMinimal, # nsenter
-  iptables,
-  aardvark-dns,
-  netavark,
-  passt,
-}:
-
-let
-  binPath = lib.makeBinPath (
-    [
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isLinux [
-      runc
-      crun
-      conmon
-      slirp4netns
-      fuse-overlayfs
-      util-linuxMinimal
-      iptables
-    ]
-    ++ extraPackages
-  );
-
-  helpersBin = symlinkJoin {
-    name = "${buildah-unwrapped.pname}-helper-binary-wrapper-${buildah-unwrapped.version}";
-
-    # this only works for some binaries, others may need to be added to `binPath` or in the modules
-    paths = [
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isLinux [
-      aardvark-dns
-      netavark
-      passt
-    ];
-  };
-
-in
-runCommand buildah-unwrapped.name
-  {
-    name = "${buildah-unwrapped.pname}-wrapper-${buildah-unwrapped.version}";
-    inherit (buildah-unwrapped) pname version passthru;
-
-    preferLocalBuild = true;
-
-    meta = removeAttrs buildah-unwrapped.meta [ "outputsToInstall" ];
-
-    outputs = [
-      "out"
-      "man"
-    ];
-
-    nativeBuildInputs = [
-      makeBinaryWrapper
-    ];
-
-  }
-  ''
-    ln -s ${buildah-unwrapped.man} $man
-
-    mkdir -p $out
-    ln -s ${buildah-unwrapped}/share $out/share
-    makeWrapper ${buildah-unwrapped}/bin/buildah $out/bin/buildah \
-      --set CONTAINERS_HELPER_BINARY_DIR ${helpersBin}/bin \
-      --prefix PATH : ${binPath}
-  ''
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 595f98e9eb3d..8bb907fdfeb8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1759,9 +1759,6 @@ with pkgs;
     hash = "sha256-YjIZlWOAc1SzvLWs6z3BNlAvAixrDvdDmHqD9m/uWlw=";
   };
 
-  buildah = callPackage ../development/tools/buildah/wrapper.nix { };
-  buildah-unwrapped = callPackage ../development/tools/buildah { };
-
   cabal2nix-unwrapped = haskell.lib.compose.justStaticExecutables (
     haskellPackages.generateOptparseApplicativeCompletions [ "cabal2nix" ] haskellPackages.cabal2nix
   );
