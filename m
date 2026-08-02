From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] xtool: init at 1.24.0
Date: Sun, 02 Aug 2026 19:15:47 +0000
Message-ID: <548520.patch.d9eb8be2f1b3@nixpkgs.nixlore.dev>
In-Reply-To: <548520@nixpkgs.nixlore.dev>
References: <548520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548520/commits/d9eb8be2f1b38ffe1f846b4479a68022bb29fcd2
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/by-name/xt/xtool/package.nix             | 135 ++++++++++++++++++
 .../xt/xtool/sdk-version-overrides.patch      |  41 ++++++
 pkgs/by-name/xt/xtool/sdk.nix                 |  45 ++++++
 3 files changed, 221 insertions(+)
 create mode 100644 pkgs/by-name/xt/xtool/package.nix
 create mode 100644 pkgs/by-name/xt/xtool/sdk-version-overrides.patch
 create mode 100644 pkgs/by-name/xt/xtool/sdk.nix

diff --git a/pkgs/by-name/xt/xtool/package.nix b/pkgs/by-name/xt/xtool/package.nix
new file mode 100644
index 000000000000..a6a27c185d88
--- /dev/null
+++ b/pkgs/by-name/xt/xtool/package.nix
@@ -0,0 +1,135 @@
+{
+  lib,
+  callPackage,
+  coreutils,
+  stdenv,
+  fetchFromGitHub,
+  fetchSwiftPMDeps,
+  gnutar,
+  makeWrapper,
+  swift,
+  swiftpm,
+  pkg-config,
+  libimobiledevice,
+  libimobiledevice-glue,
+  libplist,
+  libusbmuxd,
+  linkFarm,
+  llvmPackages,
+  open-apple-macros,
+  openssl,
+  unzip,
+  versionCheckHook,
+  xz,
+  zip,
+  zlib,
+}:
+
+let
+  # same layout as the darwin-tools-linux-llvm release
+  toolset = linkFarm "xtool-toolset" {
+    "bin/ld64.lld" = lib.getExe' llvmPackages.lld "ld64.lld";
+    "bin/libtool" = lib.getExe' llvmPackages.llvm "llvm-libtool-darwin";
+    "bin/dsymutil" = lib.getExe' llvmPackages.llvm "dsymutil";
+  };
+
+  # same layout as the OpenAppleMacros release
+  openAppleMacros = linkFarm "xtool-open-apple-macros" {
+    "info.json" = "${open-apple-macros}/share/open-apple-macros/info.json";
+    OpenAppleMacrosServer = "${open-apple-macros}/libexec/swift/plugins/OpenAppleMacrosServer";
+  };
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xtool";
+  version = "1.24.0";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "xtool-org";
+    repo = "xtool";
+    tag = finalAttrs.version;
+    hash = "sha256-M02JxXLd65daN+/CtpC5jaRw/Pv9VKVbCawHvHjFfxw=";
+  };
+
+  patches = [ ./sdk-version-overrides.patch ];
+
+  swiftpmDeps = fetchSwiftPMDeps {
+    inherit (finalAttrs) pname version src;
+    hash = "sha256-8T66nOMEl+agG8dJ2gU7o83sKkyexTMg0qeMR/q9ZS0=";
+  };
+
+  nativeBuildInputs = [
+    makeWrapper
+    pkg-config
+    swift
+    swiftpm
+  ];
+
+  buildInputs = [
+    libimobiledevice
+    libimobiledevice-glue
+    libplist
+    libusbmuxd
+    openssl
+    xz
+    zlib
+  ];
+
+  env = {
+    XTOOL_VERSION = finalAttrs.version;
+    # use the nixpkgs libraries instead of downloading prebuilt xcframeworks
+    XTL_SYSTEM_LIBRARIES = "1";
+  };
+
+  doCheck = true;
+
+  makeWrapperArgs = [
+    # commands xtool runs from PATH
+    "--suffix"
+    "PATH"
+    ":"
+    (lib.makeBinPath [
+      coreutils
+      gnutar
+      unzip
+      zip
+    ])
+  ]
+  # build the Darwin SDK with nixpkgs' tools instead of downloaded binaries
+  # Xcode provides the SDK on macOS
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    "--set-default"
+    "XTL_TOOLSET_TARBALL"
+    toolset
+    "--set-default"
+    "XTL_OAM_TARBALL"
+    openAppleMacros
+  ];
+
+  postInstall = ''
+    wrapProgram "$out/bin/xtool" "''${makeWrapperArgs[@]}"
+  '';
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru = {
+    sdk = callPackage ./sdk.nix { xtool = finalAttrs.finalPackage; };
+  };
+
+  meta = {
+    description = "Cross-platform Xcode replacement";
+    homepage = "https://xtool.sh";
+    changelog = "https://github.com/xtool-org/xtool/releases/tag/${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ anish ];
+    mainProgram = "xtool";
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+    ]
+    ++ lib.platforms.darwin;
+  };
+})
diff --git a/pkgs/by-name/xt/xtool/sdk-version-overrides.patch b/pkgs/by-name/xt/xtool/sdk-version-overrides.patch
new file mode 100644
index 000000000000..e4cc75dfc87d
--- /dev/null
+++ b/pkgs/by-name/xt/xtool/sdk-version-overrides.patch
@@ -0,0 +1,41 @@
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: Anish Pallati <i@anish.land>
+Date: Fri, 23 Oct 2026 02:06:46 -0400
+Subject: [PATCH] sdk: include tarball overrides in the sdk version
+
+The SDK version stamp only records the pinned darwin-tools and
+OpenAppleMacros versions, so an SDK built from an override still counts
+as up to date after the override changes. Include the override paths in
+the stamp so xtool rebuilds the SDK when they change.
+
+Signed-off-by: Anish Pallati <i@anish.land>
+---
+ Sources/XToolSupport/SDKBuilder.swift | 14 +++++++++++---
+ 1 file changed, 11 insertions(+), 3 deletions(-)
+
+diff --git a/Sources/XToolSupport/SDKBuilder.swift b/Sources/XToolSupport/SDKBuilder.swift
+index c0632c4..a8d7175 100644
+--- a/Sources/XToolSupport/SDKBuilder.swift
++++ b/Sources/XToolSupport/SDKBuilder.swift
+@@ -83,10 +83,18 @@ struct SDKBuilder {
+     // tag from https://github.com/xtool-org/OpenAppleMacros
+     static let oamVersion = "1.4.1"
+ 
++    static let overrideEnvironmentVariables = ["XTL_TOOLSET_TARBALL", "XTL_OAM_TARBALL"]
++
+     static var currentSDKVersion: String {
+-        """
+-        epoch=\(sdkEpoch),darwinTools=\(darwinToolsVersion),oam=\(oamVersion)
+-        """
++        var version = "epoch=\(sdkEpoch),darwinTools=\(darwinToolsVersion),oam=\(oamVersion)"
++        // local overrides can change without the versions above changing
++        let environment = ProcessInfo.processInfo.environment
++        for name in overrideEnvironmentVariables {
++            if let path = environment[name] {
++                version += ",\(name)=\(path)"
++            }
++        }
++        return version
+     }
+ 
+     // swiftlint:disable:next function_body_length
diff --git a/pkgs/by-name/xt/xtool/sdk.nix b/pkgs/by-name/xt/xtool/sdk.nix
new file mode 100644
index 000000000000..0cc0df84bb2d
--- /dev/null
+++ b/pkgs/by-name/xt/xtool/sdk.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  runCommand,
+  darwin,
+  jq,
+  swift,
+  xtool,
+  # keep in sync with the Swift version in Nixpkgs
+  xcode ? darwin.xcode_27_1,
+}:
+
+runCommand "xtool-darwin-sdk-${xcode.version}"
+  {
+    nativeBuildInputs = [
+      jq
+      swift
+      xtool
+    ];
+    meta = {
+      description = "Darwin Swift SDK built by xtool from Xcode";
+      longDescription = ''
+        Enable `programs.xtool.sdk.enable` on NixOS, or link this to
+        `$XDG_CONFIG_HOME/swiftpm/swift-sdks/darwin.artifactbundle`
+        (`~/.swiftpm/swift-sdks/darwin.artifactbundle` if it is unset).
+        Builds that use `xtoolBuildHook` link this SDK automatically.
+      '';
+      homepage = "https://xtool.sh";
+      license = lib.licenses.unfree;
+      sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+      inherit (xtool.meta) maintainers;
+      platforms = [
+        "x86_64-linux"
+        "aarch64-linux"
+      ];
+      hydraPlatforms = [ ];
+    };
+  }
+  ''
+    xtool sdk build ${xcode} "$TMPDIR"
+    mv "$TMPDIR/darwin.xtoolsdk" "$out"
+
+    # headers xtool sdk install would add from the host Swift toolchain
+    resources=$(swiftc -print-target-info | jq -r .paths.runtimeResourcePath)
+    cp -r "$resources/clang/include" "$out/Developer/Toolchains/XcodeDefault.xctoolchain/usr/lib/swift/clang/include"
+  ''
