From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] teamtype: run all checks on release binary
Date: Tue, 18 Aug 2026 14:09:31 +0000
Message-ID: <553936.patch.741c1daf0169@nixpkgs.nixlore.dev>
In-Reply-To: <553936@nixpkgs.nixlore.dev>
References: <553936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553936/commits/741c1daf0169394a73134fd1d4147709972f26af
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 pkgs/by-name/te/teamtype/package.nix | 24 ++++++++++++++++--------
 1 file changed, 16 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/te/teamtype/package.nix b/pkgs/by-name/te/teamtype/package.nix
index 48a847e1075e..00ed60400419 100644
--- a/pkgs/by-name/te/teamtype/package.nix
+++ b/pkgs/by-name/te/teamtype/package.nix
@@ -1,12 +1,15 @@
 {
   fetchFromGitHub,
   lib,
+  stdenv,
   rustPlatform,
   versionCheckHook,
   installShellFiles,
   nix-update-script,
   pkg-config,
   libgit2,
+  neovim,
+  writableTmpDirAsHomeHook,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -50,14 +53,19 @@ rustPlatform.buildRustPackage (finalAttrs: {
   nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
 
-  # E2E Tests fail reporting:
-  # Before running e2e tests you must build /build/source/target/debug/teamtype
-  checkFlags = [
-    "--skip=nvim_processes_deltas_correctly"
-    "--skip=nvim_sends_correct_delta"
-    "--skip=nvim_sends_something_to_socket"
-    "--skip=plugin_loaded"
-    "--skip=teamtype_executable_from_nvim"
+  nativeCheckInputs = [
+    neovim
+    writableTmpDirAsHomeHook
+  ];
+
+  preCheck = ''
+    substituteInPlace .cargo/config.toml \
+      --replace-fail 'target/debug/teamtype' 'target/${stdenv.hostPlatform.rust.rustcTarget}/release/teamtype'
+  '';
+
+  # watcher tests use FSEvents which hangs in the macOS sandbox
+  checkFlags = lib.optionals stdenv.hostPlatform.isDarwin [
+    "--skip=watcher::"
   ];
 
   passthru.updateScript = nix-update-script { };
