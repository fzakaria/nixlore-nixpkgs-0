From: "Esteve Fernandez" <esteve@apache.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mise: 2026.8.6 -> 2026.9.1
Date: Thu, 03 Sep 2026 14:11:32 +0000
Message-ID: <559539.patch.2d1504523d0e@nixpkgs.nixlore.dev>
In-Reply-To: <559539@nixpkgs.nixlore.dev>
References: <559539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559539/commits/2d1504523d0eed28f61c30b8e1e4b37d4382e7ee
X-GitHub-Login: esteve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ...pile-baked-registry-in-release-tests.patch | 21 +++++++++++++++++++
 pkgs/by-name/mi/mise/package.nix              | 21 +++++++++++--------
 2 files changed, 33 insertions(+), 9 deletions(-)
 create mode 100644 pkgs/by-name/mi/mise/0001-registry-compile-baked-registry-in-release-tests.patch

diff --git a/pkgs/by-name/mi/mise/0001-registry-compile-baked-registry-in-release-tests.patch b/pkgs/by-name/mi/mise/0001-registry-compile-baked-registry-in-release-tests.patch
new file mode 100644
index 000000000000..44000c27fef4
--- /dev/null
+++ b/pkgs/by-name/mi/mise/0001-registry-compile-baked-registry-in-release-tests.patch
@@ -0,0 +1,21 @@
+From 1b8e4be05557ce49c8962c0b893e5877c303d015 Mon Sep 17 00:00:00 2001
+From: Esteve Fernandez <esteve@apache.org>
+Date: Fri, 4 Sep 2026 15:07:48 +0200
+Subject: [PATCH] registry: compile baked registry in release tests
+
+Signed-off-by: Esteve Fernandez <esteve@apache.org>
+
+
+diff --git a/src/registry.rs b/src/registry.rs
+index 653669b..784ee51 100644
+--- a/src/registry.rs
++++ b/src/registry.rs
+@@ -26,7 +26,7 @@ use url::Url;
+ // the registry is generated from registry/ in the project root
+ static BAKED_REGISTRY: Registry = include!(concat!(env!("OUT_DIR"), "/registry.rs"));
+ 
+-#[cfg(debug_assertions)]
++#[cfg(any(test, debug_assertions))]
+ pub(crate) fn baked_registry() -> &'static Registry {
+     &BAKED_REGISTRY
+ }
diff --git a/pkgs/by-name/mi/mise/package.nix b/pkgs/by-name/mi/mise/package.nix
index 39253c125873..1fa575db6048 100644
--- a/pkgs/by-name/mi/mise/package.nix
+++ b/pkgs/by-name/mi/mise/package.nix
@@ -22,16 +22,18 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "mise";
-  version = "2026.8.6";
+  version = "2026.9.1";
 
   src = fetchFromGitHub {
     owner = "jdx";
     repo = "mise";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-dm+cIb6i+npYSIUfxaEi3ohumeT9lXXlQwYREndwZFE=";
+    hash = "sha256-fafwSP96jUDfe49K5HgxuqzQhrbcs+OnUMYkeW+ATwA=";
   };
 
-  cargoHash = "sha256-VzRNo2fa4n4oOw27itjFebKpIhSdm8UmI/xdBBJIh9g=";
+  patches = [ ./0001-registry-compile-baked-registry-in-release-tests.patch ];
+
+  cargoHash = "sha256-q/4MYmQ01RRMiJ7OvFUo06R8capujrmLTdDsl5GAfXk=";
 
   nativeBuildInputs = [
     installShellFiles
@@ -79,12 +81,17 @@ rustPlatform.buildRustPackage (finalAttrs: {
   checkFlags = [
     # last_modified will always be different in nix
     "--skip=tera::tests::test_last_modified"
+    # bootstrap node-gyp through aube requires network access
+    "--skip=mise_binary_services_aube_node_gyp_bootstrap_trampoline"
+    # we don't care about brew tests and a lot of them fails here
+    "--skip=system::packages::brew::cask::tests::"
   ]
   ++ lib.optionals (stdenv.hostPlatform.isDarwin) [
     # shell out to macOS system binaries that the darwin sandbox refuses to exec
     "--skip=system::defaults::tests::test_status_missing_keys_are_unset"
-    # we don't care about brew tests and a lot of them fails here
-    "--skip=system::packages::brew::cask::tests::"
+    # macOS's sandbox-exec is unavailable in the macOS Nix sandbox.
+    "--skip=cmd::tests::test_macos_sandbox_preserves_piped_stdin"
+    "--skip=sandbox::macos::tests::"
   ];
 
   cargoTestFlags = [ "--all-features" ];
@@ -97,10 +104,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
   postInstall = ''
     installManPage ./man/man1/mise.1
 
-    substituteInPlace ./completions/{mise.bash,mise.fish,_mise}  \
-      --replace-fail 'usage &> /dev/null' '${lib.getExe usage} &> /dev/null' \
-      --replace-fail 'usage complete-word' '${lib.getExe usage} complete-word'
-
     installShellCompletion \
       --bash ./completions/mise.bash \
       --fish ./completions/mise.fish \
