From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] wild-unwrapped: 0.8.0 -> 0.9.0
Date: Sun, 24 May 2026 02:14:39 +0000
Message-ID: <523514.patch.f02afd724b76@nixpkgs.nixlore.dev>
In-Reply-To: <523514@nixpkgs.nixlore.dev>
References: <523514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523514/commits/f02afd724b76be0135501aeb661a32e3e3a18ab4
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/wi/wild-unwrapped/adapterTest.nix |  5 +++++
 pkgs/by-name/wi/wild-unwrapped/package.nix    | 19 +++++++++++++------
 2 files changed, 18 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/wi/wild-unwrapped/adapterTest.nix b/pkgs/by-name/wi/wild-unwrapped/adapterTest.nix
index aaa578b97857..74b61d82632e 100644
--- a/pkgs/by-name/wi/wild-unwrapped/adapterTest.nix
+++ b/pkgs/by-name/wi/wild-unwrapped/adapterTest.nix
@@ -14,6 +14,7 @@
   clang-tools,
   useWildLinker,
   hello,
+  taplo,
 }:
 let
   # These wrappers are REQUIRED for the Wild test suite to pass
@@ -103,6 +104,10 @@ in
       stdenv.cc.libc.static
     ];
 
+    nativeCheckInputs = [
+      taplo
+    ];
+
     # https://github.com/davidlattimore/wild/discussions/832#discussioncomment-14482948
     checkFlags = lib.optionals stdenv.hostPlatform.isAarch64 [
       "--skip=integration_test::program_name_71___unresolved_symbols_object_c__"
diff --git a/pkgs/by-name/wi/wild-unwrapped/package.nix b/pkgs/by-name/wi/wild-unwrapped/package.nix
index 7e387dd30d8a..6a83893c4a32 100644
--- a/pkgs/by-name/wi/wild-unwrapped/package.nix
+++ b/pkgs/by-name/wi/wild-unwrapped/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   fetchFromGitHub,
   callPackage,
   versionCheckHook,
@@ -10,20 +11,24 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "wild-unwrapped";
-  version = "0.8.0";
+  version = "0.9.0";
 
   src = fetchFromGitHub {
     owner = "wild-linker";
     repo = "wild";
     tag = finalAttrs.version;
-    hash = "sha256-E5cmZuOtF+MNTPyalKjnguhin70zqtDDB0D71ZpeE48=";
+    hash = "sha256-v4lPgZDPvRTAekkU9Vku9llgpOsaVtKt91VFUGrEeKw=";
   };
 
-  cargoHash = "sha256-r0r7sN1SW5TIybHORfzJkN51Y0REEC2/h7q71GxUgAM=";
+  __structuredAttrs = true;
 
-  cargoBuildFlags = [ "-p wild-linker" ];
+  cargoHash = "sha256-ADJLtTRXcVWcbvgwXvCs0wxcGp2XP1LZJUJ4hpuzVHQ=";
+
+  cargoBuildFlags = [
+    "-p"
+    "wild-linker"
+  ];
 
-  strictDeps = true;
   nativeBuildInputs = [
     pkg-config
   ];
@@ -54,6 +59,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     ];
     mainProgram = "wild";
     maintainers = with lib.maintainers; [ RossSmyth ];
-    platforms = lib.platforms.linux;
+    # Wild can run on Linux and Darwin, but can only target ELF platforms.
+    # On linux this is native, on Darwin this is cross (or emulated)
+    platforms = with lib.platforms; lib.optionals (stdenv.targetPlatform.isElf) (linux ++ darwin);
   };
 })
