From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitu: 0.40.0 -> 0.41.0
Date: Sun, 29 Mar 2026 20:32:27 +0000
Message-ID: <504799.patch.60e3da3bbd25@nixpkgs.nixlore.dev>
In-Reply-To: <504799@nixpkgs.nixlore.dev>
References: <504799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504799/commits/60e3da3bbd253fb3b91ce266ab7c065b318f22b3
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/gitu/package.nix              | 12 +++----
 pkgs/by-name/gi/gitu/unit-tests-compile.patch | 31 -------------------
 2 files changed, 4 insertions(+), 39 deletions(-)
 delete mode 100644 pkgs/by-name/gi/gitu/unit-tests-compile.patch

diff --git a/pkgs/by-name/gi/gitu/package.nix b/pkgs/by-name/gi/gitu/package.nix
index 331ab35977b2..77436798588b 100644
--- a/pkgs/by-name/gi/gitu/package.nix
+++ b/pkgs/by-name/gi/gitu/package.nix
@@ -11,20 +11,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "gitu";
-  version = "0.40.0";
+  version = "0.41.0";
 
   src = fetchFromGitHub {
     owner = "altsem";
     repo = "gitu";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-JNa9foW5z0NrXk5r/Oep20+u7YRhkzMIZQPHlZVifGI=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Q1U9a9GZJcpAF6VDqBGZW4eBW/5P6uz+C+/2+/vjqTM=";
   };
 
-  patches = [
-    ./unit-tests-compile.patch
-  ];
-
-  cargoHash = "sha256-mQ5xXYVmadmNx57nnJGICZ2dhll+V3PkYK+hwTTfdVE=";
+  cargoHash = "sha256-RP8n3RZzWA0AYhsRnblmzefRsT6+Qje2ah7eFYk69ow=";
 
   nativeBuildInputs = [
     pkg-config
diff --git a/pkgs/by-name/gi/gitu/unit-tests-compile.patch b/pkgs/by-name/gi/gitu/unit-tests-compile.patch
deleted file mode 100644
index fe071adde849..000000000000
--- a/pkgs/by-name/gi/gitu/unit-tests-compile.patch
+++ /dev/null
@@ -1,31 +0,0 @@
-diff --git i/src/git/parse/status/mod.rs w/src/git/parse/status/mod.rs
-index 5595ca1..8929d79 100644
---- i/src/git/parse/status/mod.rs
-+++ w/src/git/parse/status/mod.rs
-@@ -703,10 +703,12 @@ R  old.rs -> new.rs
-             for c2 in &status_chars {
-                 input.push(*c1);
-                 input.push(*c2);
-+                let c1_str = c1.to_string();
-+                let c2_str = c2.to_string();
-                 input.push_str(&format!(
-                     " file_{}_{}.txt\n",
--                    if *c1 == ' ' { "space" } else { &c1.to_string() },
--                    if *c2 == ' ' { "space" } else { &c2.to_string() }
-+                    if *c1 == ' ' { "space" } else { &c1_str },
-+                    if *c2 == ' ' { "space" } else { &c2_str }
-                 ));
-                 count += 1;
-             }
-diff --git i/src/tests/remote.rs w/src/tests/remote.rs
-index 7a81a50..0ac14f5 100644
---- i/src/tests/remote.rs
-+++ w/src/tests/remote.rs
-@@ -1,6 +1,6 @@
- use git2::{Buf, Error, Repository};
- 
--use crate::{git::remote::*, repo_setup_clone, setup_clone, tests::helpers::RepoTestContext};
-+use crate::{git::remote::*, repo_setup_clone, tests::helpers::RepoTestContext};
- 
- use super::*;
- 
