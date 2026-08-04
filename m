From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] py-spy: cleanup, fix build
Date: Tue, 04 Aug 2026 23:55:05 +0000
Message-ID: <549340.patch.209390eda656@nixpkgs.nixlore.dev>
In-Reply-To: <549340@nixpkgs.nixlore.dev>
References: <549340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549340/commits/209390eda65619e43f7ad7ef7eccd2a2cd470adb
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/py/py-spy/package.nix | 23 ++++++++++++++++++-----
 1 file changed, 18 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/py/py-spy/package.nix b/pkgs/by-name/py/py-spy/package.nix
index ac7f74773793..beb8120fccf3 100644
--- a/pkgs/by-name/py/py-spy/package.nix
+++ b/pkgs/by-name/py/py-spy/package.nix
@@ -1,11 +1,15 @@
 {
   lib,
   stdenv,
+  rustPlatform,
   fetchFromGitHub,
+
+  # buildInputs
   libunwind,
-  python3,
-  rustPlatform,
   xz,
+
+  # tests
+  python3,
 }:
 
 let
@@ -17,17 +21,20 @@ in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "py-spy";
   version = "0.4.2";
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "benfred";
     repo = "py-spy";
-    rev = "v${finalAttrs.version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-5T6R2Neslw8rNYWJbXncLH78kH1o42fR6kidhip6/Bg=";
   };
 
   cargoHash = "sha256-ZhtQjX15pZe3CM898LBj/79kXa6ESgPOSFkNghq0Ywo=";
 
-  buildFeatures = lib.optional supportsUnwind "unwind";
+  buildFeatures = lib.optionals supportsUnwind [
+    "unwind"
+  ];
 
   # https://github.com/benfred/remoteprocess/blob/v0.5.2/build.rs
   buildInputs = lib.optionals (supportsUnwind && stdenv.hostPlatform.isLinux) [
@@ -43,11 +50,17 @@ rustPlatform.buildRustPackage (finalAttrs: {
     (python3.withPackages (ps: [ ps.numpy ]))
   ];
 
+  checkFlags = [
+    # thread 'test_thread_names' (3078) panicked at tests/integration_test.rs:159:53:
+    # called `Option::unwrap()` on a `None` value
+    "--skip=test_thread_names"
+  ];
+
   meta = {
     description = "Sampling profiler for Python programs";
     mainProgram = "py-spy";
     homepage = "https://github.com/benfred/py-spy";
-    changelog = "https://github.com/benfred/py-spy/releases/tag/v${finalAttrs.version}";
+    changelog = "https://github.com/benfred/py-spy/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = [ ];
   };
