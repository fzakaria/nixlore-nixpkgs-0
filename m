From: "Sam" <30577766+Samasaur1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] sentry-cli: partial fix
Date: Fri, 17 Oct 2025 04:29:52 +0000
Message-ID: <452812.patch.eb8c425e1886@nixpkgs.nixlore.dev>
In-Reply-To: <452812@nixpkgs.nixlore.dev>
References: <452812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452812/commits/eb8c425e18863a464425050a2ddc0a4f1f44842c
X-GitHub-Login: Samasaur1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../se/sentry-cli/fix-swift-lib-path.patch     | 13 +++++++++++++
 pkgs/by-name/se/sentry-cli/package.nix         | 18 +++++++++++++++++-
 2 files changed, 30 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/se/sentry-cli/fix-swift-lib-path.patch

diff --git a/pkgs/by-name/se/sentry-cli/fix-swift-lib-path.patch b/pkgs/by-name/se/sentry-cli/fix-swift-lib-path.patch
new file mode 100644
index 000000000000..9d3b0dedd16d
--- /dev/null
+++ b/pkgs/by-name/se/sentry-cli/fix-swift-lib-path.patch
@@ -0,0 +1,13 @@
+diff --git a/apple-catalog-parsing/build.rs b/apple-catalog-parsing/build.rs
+index 2ab4c71b..80301b1a 100644
+--- a/apple-catalog-parsing/build.rs
++++ b/apple-catalog-parsing/build.rs
+@@ -30,7 +30,7 @@ fn main() {
+     // Add necessary libraries to the linker search path. Without this line, compiling fails
+     // on systems without Xcode installed (xcode-select is still required).
+     println!(
+-        "cargo:rustc-link-search=native=/Library/Developer/CommandLineTools/usr/lib/swift/macosx"
++        "cargo:rustc-link-search=native=/usr/lib/swift/macosx"
+     );
+ 
+     let out_dir = env::var("OUT_DIR").expect("OUT_DIR is set for build scripts");
diff --git a/pkgs/by-name/se/sentry-cli/package.nix b/pkgs/by-name/se/sentry-cli/package.nix
index 4011acc62608..16b0547b0ca1 100644
--- a/pkgs/by-name/se/sentry-cli/package.nix
+++ b/pkgs/by-name/se/sentry-cli/package.nix
@@ -6,6 +6,9 @@
   openssl,
   pkg-config,
   stdenv,
+  swift,
+  swiftpm,
+  writeShellScriptBin,
 }:
 rustPlatform.buildRustPackage rec {
   pname = "sentry-cli";
@@ -22,11 +25,24 @@ rustPlatform.buildRustPackage rec {
   # Needed to get openssl-sys to use pkgconfig.
   OPENSSL_NO_VENDOR = 1;
 
+  patches = [
+    ./fix-swift-lib-path.patch
+  ];
+
   buildInputs = [ openssl ];
   nativeBuildInputs = [
     installShellFiles
     pkg-config
-  ];
+  ] ++ (lib.optionals stdenv.hostPlatform.isDarwin [
+      swift
+      swiftpm
+      (writeShellScriptBin "xcode-select" ''
+        echo $DEVELOPER_DIR
+      '')
+  ]);
+
+  # By default including `swiftpm` in `nativeBuildInputs` will take over `buildPhase`
+  dontUseSwiftpmBuild = true;
 
   cargoHash = "sha256-6AM1oGX4q6kHePiS0fsoXPt0b89O9WItIBukPIwapJQ=";
 
