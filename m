From: "Mikalai Seva" <mikalai.seva@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nufmt: 0-unstable-2025-12-29 -> 0-unstable-2026-03-26
Date: Thu, 26 Mar 2026 12:36:44 +0000
Message-ID: <503731.patch.45c295e46955@nixpkgs.nixlore.dev>
In-Reply-To: <503731@nixpkgs.nixlore.dev>
References: <503731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503731/commits/45c295e4695582523e751725ca4c6db9c362a96e
X-GitHub-Login: asakura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nu/nufmt/package.nix | 20 ++++++++++----------
 1 file changed, 10 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/nu/nufmt/package.nix b/pkgs/by-name/nu/nufmt/package.nix
index c195c54be827..a67d8406714a 100644
--- a/pkgs/by-name/nu/nufmt/package.nix
+++ b/pkgs/by-name/nu/nufmt/package.nix
@@ -7,29 +7,29 @@
 }:
 rustPlatform.buildRustPackage {
   pname = "nufmt";
-  version = "0-unstable-2025-12-29";
+  version = "0-unstable-2026-03-26";
 
   src = fetchFromGitHub {
     owner = "nushell";
     repo = "nufmt";
-    rev = "c03e166babe7b77f1a80a7916ab1e8e2437bba06";
-    hash = "sha256-VZiRmo9/jxAFCSr2bHrf89qb6o1Obwt2+O3NrIrokZo=";
+    rev = "074930a23bc89a5f720a0d46ac2853f3153817c2";
+    hash = "sha256-XqiUPAVM6OuyNo9HbBKW+OKQrE7QbSjDRtyfmIYQRxs=";
   };
 
   nativeBuildInputs = [
     rustPlatform.bindgenHook
   ];
 
-  cargoHash = "sha256-BpKhgF3LUQRL1mNCR5Iq4/Q+eRaOf+JgQCuUfloRhzk=";
+  cargoHash = "sha256-heHFiW1/2qV6BJH7Y0ObSV1sPfVaU0m2KLbASdzca8s=";
 
-  # NOTE: Patch follows similar intention upstream https://github.com/nushell/nufmt/commit/35962223fbd4c1a924b4ccfb8c7ad81fe2863b86
+  # NOTE: Patch follows similar intention upstream https://github.com/nushell/nufmt/commit/074930a23bc89a5f720a0d46ac2853f3153817c2
   postPatch = ''
-    substituteInPlace tests/main.rs --replace-fail \
-      'const TEST_BINARY: &str = "target/debug/nufmt";' \
-      'const TEST_BINARY: &str = "target/${stdenv.hostPlatform.rust.rustcTarget}/release/nufmt";'
     substituteInPlace tests/ground_truth.rs --replace-fail \
-      'const TEST_BINARY: &str = "target/debug/nufmt";' \
-      'const TEST_BINARY: &str = "target/${stdenv.hostPlatform.rust.rustcTarget}/release/nufmt";'
+      '        let path = PathBuf::from(target_dir).join("debug").join(exe_name);' \
+      '        let path = PathBuf::from(target_dir).join("${stdenv.hostPlatform.rust.rustcTarget}/release").join(exe_name);'
+    substituteInPlace tests/ground_truth.rs --replace-fail \
+      '    let default_path = PathBuf::from("target").join("debug").join(exe_name);' \
+      '    let default_path = PathBuf::from("target").join("${stdenv.hostPlatform.rust.rustcTarget}/release").join(exe_name);'
   '';
 
   passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
