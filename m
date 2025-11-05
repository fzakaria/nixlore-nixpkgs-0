From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nix-init-unwrapped: init
Date: Wed, 05 Nov 2025 14:18:36 +0000
Message-ID: <458833.patch.316c3dce5660@nixpkgs.nixlore.dev>
In-Reply-To: <458833@nixpkgs.nixlore.dev>
References: <458833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458833/commits/316c3dce56603bd40b0b08cd266be68fa6737f50
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this allows wrapping with custom nix/nurl without incurring a rebuild
---
 .../ni/nix-init-unwrapped/get_nix_license.nix |  72 +++++++++++
 .../by-name/ni/nix-init-unwrapped/package.nix |  97 +++++++++++++++
 pkgs/by-name/ni/nix-init/get_nix_license.nix  |  72 -----------
 pkgs/by-name/ni/nix-init/package.nix          | 116 ++++--------------
 4 files changed, 195 insertions(+), 162 deletions(-)
 create mode 100644 pkgs/by-name/ni/nix-init-unwrapped/get_nix_license.nix
 create mode 100644 pkgs/by-name/ni/nix-init-unwrapped/package.nix
 delete mode 100644 pkgs/by-name/ni/nix-init/get_nix_license.nix

diff --git a/pkgs/by-name/ni/nix-init-unwrapped/get_nix_license.nix b/pkgs/by-name/ni/nix-init-unwrapped/get_nix_license.nix
new file mode 100644
index 000000000000..dc4fcf5c7227
--- /dev/null
+++ b/pkgs/by-name/ni/nix-init-unwrapped/get_nix_license.nix
@@ -0,0 +1,72 @@
+# vendored from src/get-nix-license.nix
+
+{ lib, writeText }:
+
+let
+  inherit (lib)
+    attrNames
+    concatMapAttrs
+    concatStringsSep
+    filterAttrs
+    flip
+    id
+    intersectLists
+    licenses
+    mapAttrsToList
+    optionalAttrs
+    pipe
+    warn
+    ;
+
+  licenseMap = flip concatMapAttrs licenses (
+    k: v: optionalAttrs (v ? spdxId && !v.deprecated) { ${v.spdxId} = k; }
+  );
+
+  deprecatedAliases = {
+    "AGPL-3.0" = "agpl3Only";
+    "BSD-2-Clause-FreeBSD" = "bsd2WithViews";
+    "BSD-2-Clause-NetBSD" = "bsd2";
+    "GFDL-1.1" = "fdl11Only";
+    "GFDL-1.2" = "fdl12Only";
+    "GFDL-1.3" = "fdl13Only";
+    "GPL-1.0" = "gpl1Only";
+    "GPL-1.0+" = "gpl1Plus";
+    "GPL-2.0" = "gpl2Only";
+    "GPL-2.0+" = "gpl2Plus";
+    "GPL-3.0" = "gpl3Only";
+    "GPL-3.0+" = "gpl3Plus";
+    "LGPL-2.0" = "lgpl2Only";
+    "LGPL-2.0+" = "lgpl2Plus";
+    "LGPL-2.1" = "lgpl21Only";
+    "LGPL-2.1+" = "lgpl21Plus";
+    "LGPL-3.0" = "lgpl3Only";
+    "LGPL-3.0+" = "lgpl3Plus";
+  };
+
+  lints = {
+    "deprecated licenses" = intersectLists (attrNames licenseMap) (attrNames deprecatedAliases);
+
+    "invalid aliases" = attrNames (
+      filterAttrs (_: v: licenses.${v}.deprecated or true) deprecatedAliases
+    );
+  };
+
+  lint = flip pipe (
+    flip mapAttrsToList lints (k: v: if v == [ ] then id else warn "${k}: ${concatStringsSep ", " v}")
+  );
+
+  arms = lint (
+    concatStringsSep "\n        " (
+      mapAttrsToList (k: v: ''"${k}" => Some("${v}"),'') (deprecatedAliases // licenseMap)
+    )
+  );
+in
+
+writeText "get-nix-license.rs" ''
+  pub fn get_nix_license(license: &str) -> Option<&'static str> {
+      match license {
+          ${arms}
+          _ => None,
+      }
+  }
+''
diff --git a/pkgs/by-name/ni/nix-init-unwrapped/package.nix b/pkgs/by-name/ni/nix-init-unwrapped/package.nix
new file mode 100644
index 000000000000..618a38b5d12d
--- /dev/null
+++ b/pkgs/by-name/ni/nix-init-unwrapped/package.nix
@@ -0,0 +1,97 @@
+{
+  lib,
+  writeText,
+  rustPlatform,
+  fetchFromGitHub,
+  curl,
+  installShellFiles,
+  pkg-config,
+  bzip2,
+  libgit2,
+  openssl,
+  zlib,
+  zstd,
+  spdx-license-list-data,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+let
+  get-nix-license = import ./get_nix_license.nix {
+    inherit lib writeText;
+  };
+in
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "nix-init-unwrapped";
+  version = "0.3.2";
+
+  src = fetchFromGitHub {
+    owner = "nix-community";
+    repo = "nix-init";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-0RLEPVtYnwYH+pMnpO0/Evbp7x9d0RMobOVAqwgMJz4=";
+  };
+
+  cargoHash = "sha256-kk/SaP/ZtSorSSewAdf0Bq7tiMhB5dZb8v9MlsaUa0M=";
+
+  nativeBuildInputs = [
+    curl
+    installShellFiles
+    pkg-config
+  ];
+
+  buildInputs = [
+    bzip2
+    curl
+    libgit2
+    openssl
+    zlib
+    zstd
+  ];
+
+  buildNoDefaultFeatures = true;
+
+  checkFlags = [
+    # requires internet access
+    "--skip=lang::rust::tests"
+  ];
+
+  postPatch = ''
+    mkdir -p data
+    ln -s ${get-nix-license} data/get_nix_license.rs
+  '';
+
+  preBuild = ''
+    cargo run -p license-store-cache \
+      -j $NIX_BUILD_CORES --frozen \
+      data/license-store-cache.zstd ${spdx-license-list-data.json}/json/details
+  '';
+
+  postInstall = ''
+    installManPage artifacts/nix-init.1
+    installShellCompletion artifacts/nix-init.{bash,fish} --zsh artifacts/_nix-init
+  '';
+
+  env = {
+    GEN_ARTIFACTS = "artifacts";
+    # FIXME: our libgit2 is currently too new
+    #LIBGIT2_NO_VENDOR = 1;
+    ZSTD_SYS_USE_PKG_CONFIG = true;
+  };
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "--version";
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Command line tool to generate Nix packages from URLs";
+    mainProgram = "nix-init";
+    homepage = "https://github.com/nix-community/nix-init";
+    changelog = "https://github.com/nix-community/nix-init/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    license = lib.licenses.mpl20;
+    maintainers = [ lib.maintainers.eclairevoyant ];
+  };
+})
diff --git a/pkgs/by-name/ni/nix-init/get_nix_license.nix b/pkgs/by-name/ni/nix-init/get_nix_license.nix
deleted file mode 100644
index dc4fcf5c7227..000000000000
--- a/pkgs/by-name/ni/nix-init/get_nix_license.nix
+++ /dev/null
@@ -1,72 +0,0 @@
-# vendored from src/get-nix-license.nix
-
-{ lib, writeText }:
-
-let
-  inherit (lib)
-    attrNames
-    concatMapAttrs
-    concatStringsSep
-    filterAttrs
-    flip
-    id
-    intersectLists
-    licenses
-    mapAttrsToList
-    optionalAttrs
-    pipe
-    warn
-    ;
-
-  licenseMap = flip concatMapAttrs licenses (
-    k: v: optionalAttrs (v ? spdxId && !v.deprecated) { ${v.spdxId} = k; }
-  );
-
-  deprecatedAliases = {
-    "AGPL-3.0" = "agpl3Only";
-    "BSD-2-Clause-FreeBSD" = "bsd2WithViews";
-    "BSD-2-Clause-NetBSD" = "bsd2";
-    "GFDL-1.1" = "fdl11Only";
-    "GFDL-1.2" = "fdl12Only";
-    "GFDL-1.3" = "fdl13Only";
-    "GPL-1.0" = "gpl1Only";
-    "GPL-1.0+" = "gpl1Plus";
-    "GPL-2.0" = "gpl2Only";
-    "GPL-2.0+" = "gpl2Plus";
-    "GPL-3.0" = "gpl3Only";
-    "GPL-3.0+" = "gpl3Plus";
-    "LGPL-2.0" = "lgpl2Only";
-    "LGPL-2.0+" = "lgpl2Plus";
-    "LGPL-2.1" = "lgpl21Only";
-    "LGPL-2.1+" = "lgpl21Plus";
-    "LGPL-3.0" = "lgpl3Only";
-    "LGPL-3.0+" = "lgpl3Plus";
-  };
-
-  lints = {
-    "deprecated licenses" = intersectLists (attrNames licenseMap) (attrNames deprecatedAliases);
-
-    "invalid aliases" = attrNames (
-      filterAttrs (_: v: licenses.${v}.deprecated or true) deprecatedAliases
-    );
-  };
-
-  lint = flip pipe (
-    flip mapAttrsToList lints (k: v: if v == [ ] then id else warn "${k}: ${concatStringsSep ", " v}")
-  );
-
-  arms = lint (
-    concatStringsSep "\n        " (
-      mapAttrsToList (k: v: ''"${k}" => Some("${v}"),'') (deprecatedAliases // licenseMap)
-    )
-  );
-in
-
-writeText "get-nix-license.rs" ''
-  pub fn get_nix_license(license: &str) -> Option<&'static str> {
-      match license {
-          ${arms}
-          _ => None,
-      }
-  }
-''
diff --git a/pkgs/by-name/ni/nix-init/package.nix b/pkgs/by-name/ni/nix-init/package.nix
index 5504e02a8ddc..20431e401a31 100644
--- a/pkgs/by-name/ni/nix-init/package.nix
+++ b/pkgs/by-name/ni/nix-init/package.nix
@@ -1,101 +1,37 @@
 {
   lib,
-  writeText,
-  rustPlatform,
-  fetchFromGitHub,
-  curl,
-  installShellFiles,
-  pkg-config,
-  bzip2,
-  libgit2,
-  openssl,
-  zlib,
-  zstd,
-  spdx-license-list-data,
+  nix-init-unwrapped,
   nix,
   nurl,
-  versionCheckHook,
-  nix-update-script,
+  makeBinaryWrapper,
+  symlinkJoin,
 }:
 
-let
-  get-nix-license = import ./get_nix_license.nix {
-    inherit lib writeText;
-  };
-in
-
-rustPlatform.buildRustPackage (finalAttrs: {
+symlinkJoin {
   pname = "nix-init";
-  version = "0.3.2";
-
-  src = fetchFromGitHub {
-    owner = "nix-community";
-    repo = "nix-init";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-0RLEPVtYnwYH+pMnpO0/Evbp7x9d0RMobOVAqwgMJz4=";
-  };
-
-  cargoHash = "sha256-kk/SaP/ZtSorSSewAdf0Bq7tiMhB5dZb8v9MlsaUa0M=";
-
-  nativeBuildInputs = [
-    curl
-    installShellFiles
-    pkg-config
-  ];
-
-  buildInputs = [
-    bzip2
-    curl
-    libgit2
-    openssl
-    zlib
-    zstd
-  ];
-
-  buildNoDefaultFeatures = true;
-
-  checkFlags = [
-    # requires internet access
-    "--skip=lang::rust::tests"
-  ];
-
-  postPatch = ''
-    mkdir -p data
-    ln -s ${get-nix-license} data/get_nix_license.rs
-  '';
-
-  preBuild = ''
-    cargo run -p license-store-cache \
-      -j $NIX_BUILD_CORES --frozen \
-      data/license-store-cache.zstd ${spdx-license-list-data.json}/json/details
-  '';
-
-  postInstall = ''
-    installManPage artifacts/nix-init.1
-    installShellCompletion artifacts/nix-init.{bash,fish} --zsh artifacts/_nix-init
+  inherit (nix-init-unwrapped) version;
+
+  nativeBuildInputs = [ makeBinaryWrapper ];
+  paths = [ nix-init-unwrapped ];
+
+  postBuild = ''
+    wrapProgram $out/bin/nix-init \
+      --prefix PATH : ${
+        lib.makeBinPath [
+          nix
+          nurl
+        ]
+      }
   '';
 
-  env = {
-    GEN_ARTIFACTS = "artifacts";
-    # FIXME: our libgit2 is currently too new
-    # LIBGIT2_NO_VENDOR = 1;
-    NIX = lib.getExe nix;
-    NURL = lib.getExe nurl;
-    ZSTD_SYS_USE_PKG_CONFIG = true;
-  };
-
-  nativeInstallCheckInputs = [ versionCheckHook ];
-  versionCheckProgramArg = "--version";
-  doInstallCheck = true;
-
-  passthru.updateScript = nix-update-script { };
-
   meta = {
-    description = "Command line tool to generate Nix packages from URLs";
-    mainProgram = "nix-init";
-    homepage = "https://github.com/nix-community/nix-init";
-    changelog = "https://github.com/nix-community/nix-init/blob/${finalAttrs.src.tag}/CHANGELOG.md";
-    license = lib.licenses.mpl20;
-    maintainers = [ lib.maintainers.eclairevoyant ];
+    inherit (nix-init-unwrapped.meta)
+      description
+      mainProgram
+      homepage
+      changelog
+      license
+      maintainers
+      ;
   };
-})
+}
