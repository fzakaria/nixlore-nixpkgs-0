From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] dprint: use system zstd
Date: Thu, 22 Oct 2026 14:49:24 +0000
Message-ID: <577407.patch.8585a1f839c3@nixpkgs.nixlore.dev>
In-Reply-To: <577407@nixpkgs.nixlore.dev>
References: <577407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577407/commits/8585a1f839c3781a9716515d93704f8e85c2e241
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

zstd-sys is a transitive dependency:
* https://github.com/dprint/dprint/blob/0.60.1/Cargo.lock#L4271-L4279
* https://github.com/dprint/dprint/blob/0.61.1/Cargo.lock#L4315-L4323

(cherry picked from commit da1fb1a325b2b01fb91cc8ef6f89251dd9c85ad8)
---
 pkgs/by-name/dp/dprint/package.nix | 20 ++++++++++++++++----
 1 file changed, 16 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/dp/dprint/package.nix b/pkgs/by-name/dp/dprint/package.nix
index 0a7cf8736685..9f47df84c524 100644
--- a/pkgs/by-name/dp/dprint/package.nix
+++ b/pkgs/by-name/dp/dprint/package.nix
@@ -5,6 +5,8 @@
   rustPlatform,
   buildPackages,
   installShellFiles,
+  pkg-config,
+  zstd,
   writableTmpDirAsHomeHook,
   versionCheckHook,
   nix-update-script,
@@ -26,11 +28,21 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-wPN+gsanyM57BK9KYkRoFN3tf8ZboIaYf+pJxK2CW40=";
 
-  nativeBuildInputs = [ installShellFiles ];
+  nativeBuildInputs = [
+    installShellFiles
+    pkg-config
+  ];
+
+  buildInputs = [
+    zstd
+  ];
 
-  # Avoiding "Undefined symbols" such as "___unw_remove_find_dynamic_unwind_sections" since dprint 0.50.1
-  # Adding "libunwind" in buildInputs did not resolve it.
-  env.RUSTFLAGS = lib.optionalString stdenv.hostPlatform.isDarwin "-C link-args=-Wl,-undefined,dynamic_lookup";
+  env = {
+    # Avoiding "Undefined symbols" such as "___unw_remove_find_dynamic_unwind_sections" since dprint 0.50.1
+    # Adding "libunwind" in buildInputs did not resolve it.
+    RUSTFLAGS = lib.optionalString stdenv.hostPlatform.isDarwin "-C link-args=-Wl,-undefined,dynamic_lookup";
+    ZSTD_SYS_USE_PKG_CONFIG = true;
+  };
 
   # Avoiding utils::url::test::* failures in the Darwin sandbox
   __darwinAllowLocalNetworking = true;
