From: "Chris Moultrie" <821688+tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] navidromePlugins.buildRustPlugin: run rust tests on native arch when opted-in
Date: Tue, 10 Nov 2026 12:49:53 +0000
Message-ID: <586076.patch.941e3fceb765@nixpkgs.nixlore.dev>
In-Reply-To: <586076@nixpkgs.nixlore.dev>
References: <586076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586076/commits/941e3fceb76513f5c10bfbc52d1354818595f7eb
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-By: GitHub Copilot:gpt-5.6-sol
---
 .../navidrome/plugins/build-rust-plugin.nix   | 20 ++++++++++++++++++-
 .../plugins/lyrics-plugin/package.nix         |  2 ++
 2 files changed, 21 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/na/navidrome/plugins/build-rust-plugin.nix b/pkgs/by-name/na/navidrome/plugins/build-rust-plugin.nix
index 444551a56fa4..852823406f43 100644
--- a/pkgs/by-name/na/navidrome/plugins/build-rust-plugin.nix
+++ b/pkgs/by-name/na/navidrome/plugins/build-rust-plugin.nix
@@ -1,4 +1,5 @@
 {
+  buildPackages,
   rustPlatform,
   lib,
   lld,
@@ -22,17 +23,34 @@ lib.extendMkDerivation {
       src,
       cargoHash,
       bundleName ? finalAttrs.pname,
+      doCheck ? false,
       meta,
       env ? { },
       passthru ? { },
       ...
     }@args:
+    let
+      nativeTests = buildPackages.rustPlatform.buildRustPackage {
+        inherit
+          pname
+          version
+          src
+          cargoHash
+          ;
+        doCheck = true;
+        dontBuild = true;
+        dontCargoInstall = true;
+        checkType = "debug";
+        installPhase = "mkdir -p $out";
+      };
+    in
     {
       __structuredAttrs = true;
       nativeBuildInputs = [
         lld
         navidromePluginInstallHook
-      ];
+      ]
+      ++ lib.optional doCheck nativeTests;
 
       env = {
         RUSTFLAGS = "-C linker=wasm-ld";
diff --git a/pkgs/by-name/na/navidrome/plugins/lyrics-plugin/package.nix b/pkgs/by-name/na/navidrome/plugins/lyrics-plugin/package.nix
index 659ab640891d..d83fc5a1544b 100644
--- a/pkgs/by-name/na/navidrome/plugins/lyrics-plugin/package.nix
+++ b/pkgs/by-name/na/navidrome/plugins/lyrics-plugin/package.nix
@@ -18,6 +18,8 @@ buildNavidromeRustPlugin (finalAttrs: {
 
   cargoHash = "sha256-p1cv18z+Bgqz7Z7DHFv2bJ2VdTVInfi7bDIO5pqp2X8=";
 
+  doCheck = true;
+
   meta = {
     changelog = "https://github.com/J0R6IT0/navidrome-lyrics-plugin/releases/tag/v${finalAttrs.version}";
     description = "Fetches lyrics from various sources";
