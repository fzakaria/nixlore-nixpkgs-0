From: "Gerhard Schwanzer" <geri@sdf.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pijul: 1.0.0-beta.14 -> 1.0.0-beta.18
Date: Fri, 10 Jul 2026 11:02:16 +0000
Message-ID: <540284.patch.ce390846a324@nixpkgs.nixlore.dev>
In-Reply-To: <540284@nixpkgs.nixlore.dev>
References: <540284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540284/commits/ce390846a324db2957ee10fcbf3e03b2dae624e8
X-GitHub-Login: geri1701
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://crates.io/crates/pijul/1.0.0-beta.18

(cherry picked from commit 2088290617775d1f6d3cd1bb154f6cf470e7942a)

Reason: automatic backport failed because release-26.05 had pijul 1.0.0-beta.11 with a release-only rand/sanakirja patch; the patch no longer applies to 1.0.0-beta.18 and is dropped.

Assisted-by: pi coding agent / Mika (OpenAI gpt-5.6-sol)
---
 .../fix-rand-0.9-sanakirja-imports.patch      | 19 -------------------
 pkgs/by-name/pi/pijul/package.nix             |  8 +++-----
 2 files changed, 3 insertions(+), 24 deletions(-)
 delete mode 100644 pkgs/by-name/pi/pijul/fix-rand-0.9-sanakirja-imports.patch

diff --git a/pkgs/by-name/pi/pijul/fix-rand-0.9-sanakirja-imports.patch b/pkgs/by-name/pi/pijul/fix-rand-0.9-sanakirja-imports.patch
deleted file mode 100644
index 17f34d5d3f43..000000000000
--- a/pkgs/by-name/pi/pijul/fix-rand-0.9-sanakirja-imports.patch
+++ /dev/null
@@ -1,19 +0,0 @@
---- a/src/commands/git.rs
-+++ b/src/commands/git.rs
-@@ -1,6 +1,7 @@
- use anyhow::bail;
- use clap::{Parser, ValueHint};
- use libpijul::pristine::*;
-+use ::sanakirja::RootPageMut as _;
- use libpijul::*;
- use log::{debug, error, info, trace};
- use std::collections::{BTreeMap, BTreeSet, HashSet};
-@@ -564,7 +565,7 @@
-                                     tmp_path.pop();
-                                     use rand::Rng;
-                                     let s: String = rand::thread_rng()
--                                        .sample_iter(&rand::distributions::Alphanumeric)
-+                                        .sample_iter(&rand::distr::Alphanumeric)
-                                         .take(30)
-                                         .map(|x| x as char)
-                                         .collect();
diff --git a/pkgs/by-name/pi/pijul/package.nix b/pkgs/by-name/pi/pijul/package.nix
index 7252cb7eec97..4b2d9955bacc 100644
--- a/pkgs/by-name/pi/pijul/package.nix
+++ b/pkgs/by-name/pi/pijul/package.nix
@@ -15,16 +15,14 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "pijul";
-  version = "1.0.0-beta.11";
+  version = "1.0.0-beta.18";
 
   src = fetchCrate {
     inherit (finalAttrs) version pname;
-    hash = "sha256-+rMMqo2LBYlCFQJv8WFCSEJgDUbMi8DnVDKXIWm3tIk=";
+    hash = "sha256-vU41JiuxB6Bsi88st/tkt02054oN3HEN52pnLu5hMA4=";
   };
 
-  cargoHash = "sha256-IhArTiReUdj49bA+XseQpOiszK801xX5LdLj8vXD8rs=";
-
-  patches = [ ./fix-rand-0.9-sanakirja-imports.patch ];
+  cargoHash = "sha256-Ach8wLBhZ3pA5+m910Gt+oftEaO3Mu/ii+bxgnla0ak=";
 
   doCheck = false;
   nativeBuildInputs = [
