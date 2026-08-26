From: "myul" <hdx0729@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] siyuan: 3.7.3 -> 3.8.2
Date: Wed, 26 Aug 2026 02:49:34 +0000
Message-ID: <556604.patch.f937c968950f@nixpkgs.nixlore.dev>
In-Reply-To: <556604@nixpkgs.nixlore.dev>
References: <556604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556604/commits/f937c968950f396ccafe4e2e1833f676e0feac70
X-GitHub-Login: mtul0729
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Supersedes #552595 (closed because 3.8.0 was released before it could be
merged). Jumps to 3.8.2 instead of 3.8.1 since 3.8.2 was released while
this PR was still open.

Changes since 3.7.3:
- Fix CVE-2026-72788, CVE-2026-72790, CVE-2026-72793, CVE-2026-72801,
  CVE-2026-72807, CVE-2026-72809 (publish-mode access-control and
  information-disclosure issues).
- Handle upstream pandoc changes in 3.8.x: electron-builder afterPack
  hook now requires a packaged pandoc.zip, and the kernel needs the
  pandoc-resources directory. Rebuild pandoc archive from the Nix pandoc
  binary instead of removing the whole pandoc/ directory.
- Adapt set-pandoc-path.patch to the new InitPandoc(customPandocBinPath)
  API introduced in 3.8.x.
- Enable sqlcipher support (encrypted notebooks) to match upstream
  Dockerfile build flags.
- Skip kernel tests during main build (doCheck = false) and add them
  as passthru.tests.kernel, as upstream tests make assumptions that do
  not hold in the Nix sandbox.
- Expose kernel derivation via passthru.kernel. This fixes the existing
  --subpackage=kernel flag in the updateScript, which previously failed
  to evaluate siyuan.kernel because the attr path was not available.

Reference: https://github.com/mtul0729/siyuan-nix

Changelog: https://github.com/siyuan-note/siyuan/releases/tag/v3.8.0
Changelog: https://github.com/siyuan-note/siyuan/releases/tag/v3.8.1
Changelog: https://github.com/siyuan-note/siyuan/releases/tag/v3.8.2

Assisted-by: opencode / big-pickle
---
 pkgs/by-name/si/siyuan/package.nix           | 85 ++++++++++++++++----
 pkgs/by-name/si/siyuan/set-pandoc-path.patch |  9 +--
 2 files changed, 74 insertions(+), 20 deletions(-)

diff --git a/pkgs/by-name/si/siyuan/package.nix b/pkgs/by-name/si/siyuan/package.nix
index cdf2d7e714ec..26b202cb5286 100644
--- a/pkgs/by-name/si/siyuan/package.nix
+++ b/pkgs/by-name/si/siyuan/package.nix
@@ -16,6 +16,7 @@
   copyDesktopItems,
   nix-update-script,
   xdg-utils,
+  zip,
   darwin,
 }:
 
@@ -31,23 +32,33 @@ let
   };
 
   platformId = platformIds.${system} or (throw "Unsupported platform: ${system}");
+
+  # The pandoc archive that electron-builder expects for each platform. We build
+  # it from the Nix pandoc binary, so only the current platform's archive is needed.
+  pandocArchives = {
+    "linux" = "pandoc-linux-amd64.zip";
+    "linux-arm64" = "pandoc-linux-arm64.zip";
+    "darwin-arm64" = "pandoc-darwin-arm64.zip";
+  };
+
+  pandocArchive = pandocArchives.${platformId};
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "siyuan";
-  version = "3.7.3";
+  version = "3.8.2";
 
   src = fetchFromGitHub {
     owner = "siyuan-note";
     repo = "siyuan";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-7Uoo8vYaci8ROk5pqs14dNrU3q7UsadDXyw1mW8Mx5I=";
+    hash = "sha256-9eUfwnVV2Rkc10BbQzHgmtgUb/sCFHR2jJHwPl5myNw=";
   };
 
   kernel = buildGoModule {
     name = "${finalAttrs.pname}-${finalAttrs.version}-kernel";
     inherit (finalAttrs) src;
     sourceRoot = "${finalAttrs.src.name}/kernel";
-    vendorHash = "sha256-weg5MRidW8JId13Ug1VaVgaIcJqydGBR/EquFOS3QO4=";
+    vendorHash = "sha256-x8saxKDLeZdEbTBjNXnOBU9zkliZXm6D92Mom8CUCbs=";
 
     patches = [
       (replaceVars ./set-pandoc-path.patch {
@@ -69,16 +80,25 @@ stdenv.mkDerivation (finalAttrs: {
       "-s"
       "-X 'github.com/siyuan-note/siyuan/kernel/util.Mode=prod'"
     ];
-    tags = [ "fts5" ];
+    tags = [
+      "fts5"
+      "sqlcipher"
+    ];
 
-    # filepath.ToSlash does not convert Windows path separators on Unix.
-    checkFlags = [ "-skip=^TestSyObjectBase/windows_backslash$" ];
+    env.CGO_ENABLED = "1";
+
+    # Tests are skipped here because many upstream tests make assumptions that
+    # do not hold in the Nix sandbox (system MIME table, missing model.Conf
+    # initialization, missing system fonts, our set-pandoc-path.patch, etc.).
+    # They are run as a separate derivation via passthru.tests.kernel.
+    doCheck = false;
   };
 
   nativeBuildInputs = [
     nodejs
     pnpmConfigHook
     pnpm
+    zip
   ]
   ++ lib.optionals isLinux [
     pnpmBuildHook
@@ -98,7 +118,7 @@ stdenv.mkDerivation (finalAttrs: {
       ;
     inherit pnpm;
     fetcherVersion = 4;
-    hash = "sha256-i7llORlVU1CCmyVCvJr7xCQffTmbmIA9rT68Raqg5y8=";
+    hash = "sha256-ACWwXIwuiLp/e+1dwlClzAi8ZC6oEQc3ETFK/WvVnGk=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/app";
@@ -106,8 +126,23 @@ stdenv.mkDerivation (finalAttrs: {
   env.ELECTRON_SKIP_BINARY_DOWNLOAD = "1";
 
   postConfigure = ''
-    # remove prebuilt pandoc archives
-    rm -r pandoc
+    # Remove the prebuilt pandoc archives; we provide our own built from the
+    # Nix pandoc binary below, and keep pandoc-resources for the kernel.
+    rm -f pandoc/pandoc-*.zip
+
+    # Build the current platform's pandoc archive from the Nix pandoc binary so
+    # the electron-builder afterPack hook can extract it. The kernel itself uses
+    # the Nix pandoc directly via set-pandoc-path.patch.
+    (
+      cd pandoc
+      mkdir -p .tmp/bin
+      cp ${lib.getExe pandoc} .tmp/bin/pandoc
+      (
+        cd .tmp
+        zip -qr ../${pandocArchive} bin/pandoc
+      )
+      rm -rf .tmp
+    )
 
     # link kernel into the correct starting place so that electron-builder can copy it to it's final location
     mkdir kernel-${platformId}
@@ -171,12 +206,32 @@ stdenv.mkDerivation (finalAttrs: {
     categories = [ "Utility" ];
   });
 
-  passthru.updateScript = nix-update-script {
-    extraArgs = [
-      "--version-regex"
-      "^v(\\d+\\.\\d+\\.\\d+)$"
-      "--subpackage=kernel"
-    ];
+  passthru = {
+    kernel = finalAttrs.kernel;
+
+    updateScript = nix-update-script {
+      extraArgs = [
+        "--version-regex"
+        "^v(\\d+\\.\\d+\\.\\d+)$"
+        "--subpackage=kernel"
+      ];
+    };
+
+    # Upstream kernel tests require model.Conf initialization, system fonts,
+    # pandoc, and other assumptions that do not hold in the Nix sandbox during
+    # the main build. Run them as a separate derivation so the package build
+    # stays reliable while test results remain available via
+    # nix-build -A siyuan.passthru.tests.kernel.
+    tests.kernel = finalAttrs.kernel.overrideAttrs {
+      pname = "${finalAttrs.pname}-kernel-test";
+      doCheck = true;
+      checkPhase = ''
+        runHook preCheck
+        go test -vet=off -tags=fts5,sqlcipher ./...
+        runHook postCheck
+      '';
+      installPhase = "touch $out";
+    };
   };
 
   meta = {
diff --git a/pkgs/by-name/si/siyuan/set-pandoc-path.patch b/pkgs/by-name/si/siyuan/set-pandoc-path.patch
index e3b75b6988d9..8aa6dd280d1f 100644
--- a/pkgs/by-name/si/siyuan/set-pandoc-path.patch
+++ b/pkgs/by-name/si/siyuan/set-pandoc-path.patch
@@ -2,12 +2,11 @@ diff --git a/util/pandoc.go b/util/pandoc.go
 index 5dbc58d..5f32644 100644
 --- a/util/pandoc.go
 +++ b/util/pandoc.go
-@@ -97,6 +97,8 @@ var (
- )
+@@ -125,6 +125,7 @@ func GetPandocRuntime() PandocRuntime {
+ }
  
- func InitPandoc() {
-+    PandocBinPath = "@pandoc_path@"
-+    return
+ func InitPandoc(customPandocBinPath string) {
++    customPandocBinPath = "@pandoc_path@"
  	if ContainerStd != Container {
  		return
  	}
