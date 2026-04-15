From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pijul: 1.0.0-beta.9 -> 1.0.0-beta.11
Date: Wed, 15 Apr 2026 18:15:55 +0000
Message-ID: <510376.patch.916407646aef@nixpkgs.nixlore.dev>
In-Reply-To: <510376@nixpkgs.nixlore.dev>
References: <510376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510376/commits/916407646aefdb48f23208a7a7432427aa198188
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../fix-rand-0.9-sanakirja-imports.patch      | 19 +++++++++++++++++++
 pkgs/by-name/pi/pijul/package.nix             | 10 +++++++---
 2 files changed, 26 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/by-name/pi/pijul/fix-rand-0.9-sanakirja-imports.patch

diff --git a/pkgs/by-name/pi/pijul/fix-rand-0.9-sanakirja-imports.patch b/pkgs/by-name/pi/pijul/fix-rand-0.9-sanakirja-imports.patch
new file mode 100644
index 000000000000..17f34d5d3f43
--- /dev/null
+++ b/pkgs/by-name/pi/pijul/fix-rand-0.9-sanakirja-imports.patch
@@ -0,0 +1,19 @@
+--- a/src/commands/git.rs
++++ b/src/commands/git.rs
+@@ -1,6 +1,7 @@
+ use anyhow::bail;
+ use clap::{Parser, ValueHint};
+ use libpijul::pristine::*;
++use ::sanakirja::RootPageMut as _;
+ use libpijul::*;
+ use log::{debug, error, info, trace};
+ use std::collections::{BTreeMap, BTreeSet, HashSet};
+@@ -564,7 +565,7 @@
+                                     tmp_path.pop();
+                                     use rand::Rng;
+                                     let s: String = rand::thread_rng()
+-                                        .sample_iter(&rand::distributions::Alphanumeric)
++                                        .sample_iter(&rand::distr::Alphanumeric)
+                                         .take(30)
+                                         .map(|x| x as char)
+                                         .collect();
diff --git a/pkgs/by-name/pi/pijul/package.nix b/pkgs/by-name/pi/pijul/package.nix
index 9642d452aa42..389aba2be7d0 100644
--- a/pkgs/by-name/pi/pijul/package.nix
+++ b/pkgs/by-name/pi/pijul/package.nix
@@ -5,6 +5,7 @@
   rustPlatform,
   installShellFiles,
   pkg-config,
+  dbus,
   libsodium,
   openssl,
   xxHash,
@@ -14,14 +15,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "pijul";
-  version = "1.0.0-beta.9";
+  version = "1.0.0-beta.11";
 
   src = fetchCrate {
     inherit (finalAttrs) version pname;
-    hash = "sha256-jy0mzgLw9iWuoWe2ictMTL3cHnjJ5kzs6TAK+pdm28g=";
+    hash = "sha256-+rMMqo2LBYlCFQJv8WFCSEJgDUbMi8DnVDKXIWm3tIk=";
   };
 
-  cargoHash = "sha256-d2IlBtR3j6SF8AAagUQftCOqTqN70rDMlHkA9byxXyk=";
+  cargoHash = "sha256-IhArTiReUdj49bA+XseQpOiszK801xX5LdLj8vXD8rs=";
+
+  patches = [ ./fix-rand-0.9-sanakirja-imports.patch ];
 
   doCheck = false;
   nativeBuildInputs = [
@@ -29,6 +32,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     pkg-config
   ];
   buildInputs = [
+    dbus
     openssl
     libsodium
     xxHash
