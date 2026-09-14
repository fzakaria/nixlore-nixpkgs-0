From: "Yi-Jyun Pan" <me@pan93.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] d2: drop Playwright dependency
Date: Mon, 14 Sep 2026 07:06:07 +0000
Message-ID: <563115.patch.48d3eb839eec@nixpkgs.nixlore.dev>
In-Reply-To: <563115@nixpkgs.nixlore.dev>
References: <563115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563115/commits/48d3eb839eece284c537a92aa8f006a80a8f545c
X-GitHub-Login: pan93412
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

0.9.0 replaced the headless-browser renderer with a pure Go rasterizer in
d2renderers/d2raster; upstream even asserts in TestRasterPackageHasNoIOCapabilities
that its dependency closure contains no os/exec, net or plugin.

Playwright, libgbm and libdrm are therefore dead weight, and so are the
withImageSupport option (unused elsewhere in Nixpkgs) and the LD_LIBRARY_PATH
wrapper it needed. Image export now works everywhere out of the box, including
Darwin, where libdrm is unavailable and it used to be disabled. Linux users no
longer pull the ~2GB playwright-driver.browsers closure.

Verified with the resulting binary that png, svg, pdf, pptx and animated gif
export still render correctly, including CJK labels, md/latex blocks and
--sketch.

Assisted-by: Claude Code (Claude Opus 5)
---
 pkgs/by-name/d2/d2/package.nix | 26 +-------------------------
 1 file changed, 1 insertion(+), 25 deletions(-)

diff --git a/pkgs/by-name/d2/d2/package.nix b/pkgs/by-name/d2/d2/package.nix
index cbedbb9d9829..b83f10b1a9b4 100644
--- a/pkgs/by-name/d2/d2/package.nix
+++ b/pkgs/by-name/d2/d2/package.nix
@@ -1,23 +1,13 @@
 {
   lib,
-  stdenv,
   buildGo127Module,
   fetchFromGitHub,
   installShellFiles,
   git,
   testers,
   d2,
-  libdrm,
-  libgbm,
-  makeWrapper,
-  playwright-driver,
-  withImageSupport ? lib.meta.availableOn stdenv.hostPlatform libdrm,
 }:
 
-assert lib.assertMsg (
-  withImageSupport -> lib.meta.availableOn stdenv.hostPlatform libdrm
-) "d2: withImageSupport is not supported on ${stdenv.hostPlatform.system} (requires libdrm)";
-
 buildGo127Module (finalAttrs: {
   pname = "d2";
   version = "0.9.0";
@@ -47,26 +37,12 @@ buildGo127Module (finalAttrs: {
     "-X github.com/d2lang/d2/lib/version.Version=v${finalAttrs.version}"
   ];
 
-  nativeBuildInputs = [
-    installShellFiles
-    makeWrapper
-  ];
-
-  # playwright-drivers.browsers pulls down ~2GB+ for Webkit, Chrome, Firefox etc
-  buildInputs = lib.optionals withImageSupport [
-    libgbm
-    playwright-driver.browsers
-  ];
+  nativeBuildInputs = [ installShellFiles ];
 
   nativeCheckInputs = [ git ];
 
   postInstall = ''
     installManPage ci/release/template/man/d2.1
-  ''
-  # Wrap the d2 executable to set LD_LIBRARY_PATH for Playwright
-  + lib.optionalString withImageSupport ''
-    wrapProgram $out/bin/d2 \
-      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath finalAttrs.buildInputs}
   '';
 
   preCheck = ''
