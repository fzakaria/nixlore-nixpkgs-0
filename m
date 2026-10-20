From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] turbo-unwrapped: 2.9.18 -> 2.11.7
Date: Tue, 20 Oct 2026 20:05:59 +0000
Message-ID: <576529.patch.a61f408aaca6@nixpkgs.nixlore.dev>
In-Reply-To: <576529@nixpkgs.nixlore.dev>
References: <576529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576529/commits/a61f408aaca67f2ccd58894e672b72540483f442
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://github.com/vercel/turborepo/releases/tag/v2.11.7

diff: https://github.com/vercel/turborepo/compare/v2.9.18...v2.11.7
(cherry picked from commit 283a7761f09926ef0ff0b34d9836fe85c1eb877d)
---
 pkgs/by-name/tu/turbo-unwrapped/package.nix | 62 +++++++++++++--------
 1 file changed, 40 insertions(+), 22 deletions(-)

diff --git a/pkgs/by-name/tu/turbo-unwrapped/package.nix b/pkgs/by-name/tu/turbo-unwrapped/package.nix
index 533bd02b4ecf..8c3b581be4d1 100644
--- a/pkgs/by-name/tu/turbo-unwrapped/package.nix
+++ b/pkgs/by-name/tu/turbo-unwrapped/package.nix
@@ -2,48 +2,71 @@
   lib,
   stdenv,
   capnproto,
+  cctools,
   fetchFromGitHub,
-  fontconfig,
   installShellFiles,
   llvmPackages,
   nix-update-script,
-  openssl,
-  pkg-config,
   protobuf,
-  rust-jemalloc-sys,
   rustPlatform,
-  zlib,
+  xcbuild,
+  zig_0_15,
 }:
+let
+  pname = "turbo-unwrapped";
+  version = "2.11.7";
 
+  ghostty-src = fetchFromGitHub {
+    owner = "ghostty-org";
+    repo = "ghostty";
+    rev = "a887df42c56f6de86c0fe6da9c4eeca37931e083";
+    hash = "sha256-1Zz65SCk3rkJ9+Q0MmyNOTNiDSLBRIHRd3IvFM4iNXw=";
+  };
+  ghostty-deps = zig_0_15.fetchDeps {
+    inherit pname version;
+    src = ghostty-src;
+    fetchAll = true;
+    hash = "sha256-PnM+hZIlLyQwK8vJgd/Bhjt1lNIz06T8FahwliRmMrY=";
+  };
+in
 rustPlatform.buildRustPackage (finalAttrs: {
-  pname = "turbo-unwrapped";
-  version = "2.9.18";
+  inherit pname version;
 
   src = fetchFromGitHub {
     owner = "vercel";
     repo = "turborepo";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ugPkWeUJqt1KnGYC85hihHXl3JPlfbTvk4RaLIvVq2Y=";
+    hash = "sha256-kxYQLRgHHmlYkLK5X/ohK1pxevG7nXsgbW7Sz6irQus=";
   };
 
-  cargoHash = "sha256-LBGaZgW4q//VJfXIqzByQogz0o/fyQcTAAFwlHPuRUc=";
+  cargoHash = "sha256-kva0HTfCfapLhda1ppMM7e4dT/fgJzvRYw/t26p9e0s=";
 
   nativeBuildInputs = [
     capnproto
     installShellFiles
-    pkg-config
     protobuf
+    zig_0_15.hook
   ]
   # https://github.com/vercel/turbo/blob/ea740706e0592b3906ab34c7cfa1768daafc2a84/CONTRIBUTING.md#linux-dependencies
-  ++ lib.optional stdenv.hostPlatform.isLinux llvmPackages.bintools;
-
-  buildInputs = [
-    fontconfig
-    openssl
-    rust-jemalloc-sys
-    zlib
+  ++ lib.optionals stdenv.hostPlatform.isLinux [ llvmPackages.bintools ]
+  # Tools required for building `libghostty-vt-sys` on darwin.
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    cctools
+    xcbuild
   ];
 
+  dontUseZigBuild = true;
+  dontUseZigCheck = true;
+  dontUseZigInstall = true;
+
+  env = {
+    # Use vendored ghostty source and dependencies.
+    GHOSTTY_SOURCE_DIR = ghostty-src;
+    GHOSTTY_ZIG_SYSTEM_DIR = ghostty-deps;
+    # nightly features are used
+    RUSTC_BOOTSTRAP = 1;
+  };
+
   cargoBuildFlags = [
     "--package"
     "turbo"
@@ -59,11 +82,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
       --zsh <($out/bin/turbo completion zsh)
   '';
 
-  env = {
-    # nightly features are used
-    RUSTC_BOOTSTRAP = 1;
-  };
-
   passthru = {
     updateScript = nix-update-script {
       extraArgs = [
