From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clash-rs: 0.10.0 -> 0.10.3
Date: Wed, 06 May 2026 06:21:11 +0000
Message-ID: <517147.patch.ce0b10707548@nixpkgs.nixlore.dev>
In-Reply-To: <517147@nixpkgs.nixlore.dev>
References: <517147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517147/commits/ce0b1070754854e46826b7819ae8c549e6e3154d
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clash-rs/package.nix | 27 ++++++++++++++++++++++++---
 1 file changed, 24 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cl/clash-rs/package.nix b/pkgs/by-name/cl/clash-rs/package.nix
index de5edae3fcab..1e0491497091 100644
--- a/pkgs/by-name/cl/clash-rs/package.nix
+++ b/pkgs/by-name/cl/clash-rs/package.nix
@@ -6,25 +6,46 @@
   versionCheckHook,
   cmake,
   pkg-config,
+  nodejs,
+  fetchNpmDeps,
+  npmHooks,
   nix-update-script,
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "clash-rs";
-  version = "0.10.0";
+  version = "0.10.3";
 
   src = fetchFromGitHub {
     owner = "Watfaq";
     repo = "clash-rs";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-r+9tFw4B/7g/4EEYnX0Zcv4jPeGbcVgdtpAcSyk/cxA=";
+    hash = "sha256-EMciVzqaqEFjUM6gjVialv0mxOiJMgGWLA0ruxPH3hg=";
   };
 
-  cargoHash = "sha256-D/TalJ0fBD4ZoHwU6uj5P0O6xFwinL9hE91bQhxC7s8=";
+  cargoHash = "sha256-RNd96l4MS44E5gnRU5w0LRy/K08O7APfnBsJTWttg+w=";
+
+  npmDeps = fetchNpmDeps {
+    name = "${finalAttrs.pname}-${finalAttrs.version}-npm-deps";
+    inherit (finalAttrs) src;
+    sourceRoot = "${finalAttrs.src.name}/clash-dashboard";
+    hash = "sha256-x1VkR3Cs/cyHFXJyYmgXMvcMHn4shTMIOToqRgrgFnE=";
+  };
+
+  npmRoot = "clash-dashboard";
+
+  makeCacheWritable = true;
+
+  preBuild = ''
+    # clash-lib/build.rs hardcodes the npm cache as $TMPDIR/npm-cache
+    ln -sf "$npm_config_cache" "$TMPDIR/npm-cache"
+  '';
 
   nativeBuildInputs = [
     cmake
     pkg-config
     rustPlatform.bindgenHook
+    nodejs
+    npmHooks.npmConfigHook
   ];
 
   nativeInstallCheckInputs = [
