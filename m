From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cargo-c: test build-script overrides
Date: Tue, 13 Oct 2026 20:53:06 +0000
Message-ID: <573765.patch.2c280f1e0b87@nixpkgs.nixlore.dev>
In-Reply-To: <573765@nixpkgs.nixlore.dev>
References: <573765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573765/commits/2c280f1e0b8759b7cfd2a3bf97297881bea1d7bb
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/rust/native.nix  |  9 ++++++++-
 pkgs/by-name/ca/cargo-c/package.nix | 11 +++++++++++
 2 files changed, 19 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/rust/native.nix b/pkgs/build-support/rust/native.nix
index 62c5352f5901..217453021487 100644
--- a/pkgs/build-support/rust/native.nix
+++ b/pkgs/build-support/rust/native.nix
@@ -3,8 +3,15 @@
   libgit2,
 }:
 {
-  libgit2-sys = {
+  # Attr name must be the unprefixed library name
+  # libgit2 -> git2
+  # The crate name does not matter.
+  git2 = {
+    # Unprefixed name to link `-lgit2`
     rustc-link-lib = [ "git2" ];
+    # Linker search path to add
     rustc-link-search = [ "${libgit2.lib}/lib" ];
+
+    # There are other attriibutes avaliable in the cargo manual.
   };
 }
diff --git a/pkgs/by-name/ca/cargo-c/package.nix b/pkgs/by-name/ca/cargo-c/package.nix
index 159334080752..31989e67aa20 100644
--- a/pkgs/by-name/ca/cargo-c/package.nix
+++ b/pkgs/by-name/ca/cargo-c/package.nix
@@ -24,8 +24,19 @@ rustPlatform.buildRustPackage (finalAttrs: {
     hash = "sha256-yqSrpBZUa0NmsPawYKKgywmbbG4zgguwfDF667s7zdo=";
   };
 
+  __structuredAttrs = true;
   cargoHash = "sha256-yeJWZtkgCRB0ipyTslsGcJi9Fi/XoWziuv74exRhAIk=";
 
+  # Not required, I just added it so it would yell at me
+  # if it didn't work.
+  env = {
+    LIBGIT2_NO_VENDOR = true;
+  };
+
+  rustNativeDeps = {
+    inherit (rustPlatform.native) git2;
+  };
+
   nativeBuildInputs = [
     pkg-config
     (lib.getDev curl)
