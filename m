From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wild-unwrapped: 0.11.0 -> 0.10.0
Date: Sat, 24 Oct 2026 05:10:37 +0000
Message-ID: <578173.patch.94fe3153ef6a@nixpkgs.nixlore.dev>
In-Reply-To: <578173@nixpkgs.nixlore.dev>
References: <578173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578173/commits/94fe3153ef6ad376b40dfd4e555067a29e3ac80e
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wi/wild-unwrapped/adapterTest.nix |  6 +-----
 pkgs/by-name/wi/wild-unwrapped/package.nix     | 13 ++++++++++---
 2 files changed, 11 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/wi/wild-unwrapped/adapterTest.nix b/pkgs/by-name/wi/wild-unwrapped/adapterTest.nix
index d9254d1fda94..0fdd8e6d509b 100644
--- a/pkgs/by-name/wi/wild-unwrapped/adapterTest.nix
+++ b/pkgs/by-name/wi/wild-unwrapped/adapterTest.nix
@@ -102,6 +102,7 @@ in
     doInstallCheck = false;
     dontBuild = true;
     buildType = "debug";
+    cargoCheckType = "debug";
 
     checkInputs = [
       stdenv.cc.libc.out
@@ -112,11 +113,6 @@ in
       taplo
     ];
 
-    # https://github.com/davidlattimore/wild/discussions/832#discussioncomment-14482948
-    checkFlags = lib.optionals stdenv.hostPlatform.isAarch64 [
-      "--skip=integration_test::program_name_71___unresolved_symbols_object_c__"
-    ];
-
     # wild's tests compare the outputs of several different linkers. nixpkgs's
     # patching and wrappers change the output behavior, so we must make sure
     # that their behavior is compatible.
diff --git a/pkgs/by-name/wi/wild-unwrapped/package.nix b/pkgs/by-name/wi/wild-unwrapped/package.nix
index dc3ddc79f2e2..4af50d5a0698 100644
--- a/pkgs/by-name/wi/wild-unwrapped/package.nix
+++ b/pkgs/by-name/wi/wild-unwrapped/package.nix
@@ -11,18 +11,18 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "wild-unwrapped";
-  version = "0.10.0";
+  version = "0.11.0";
 
   src = fetchFromGitHub {
     owner = "wild-linker";
     repo = "wild";
     tag = finalAttrs.version;
-    hash = "sha256-jIkeR68C41jn0A3DjEpbrEYCwuqIS3n0bRed2K6c5iY=";
+    hash = "sha256-2E5W7UmWi9nBoWobZtZ5Td+0qaFSC7gKeF2t8yuZFK4=";
   };
 
   __structuredAttrs = true;
 
-  cargoHash = "sha256-GWS94lacSiUjE733wlBKVpHHbbimYIV411a812ryL3U=";
+  cargoHash = "sha256-QqSKVBus3D/JkzhxudTtlcQFsY+KQPdWAbnCcf0L2pY=";
 
   cargoBuildFlags = [
     "-p"
@@ -39,6 +39,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
   env.ZSTD_SYS_USE_PKG_CONFIG = true;
 
   doCheck = false; # Tests are ran in passthru tests
+  checkFlags = [
+    "--skip=wasm/"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isAarch64 [
+    # https://github.com/davidlattimore/wild/discussions/832#discussioncomment-14482948
+    "--skip=integration_test::program_name_71___unresolved_symbols_object_c__"
+  ];
 
   doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
