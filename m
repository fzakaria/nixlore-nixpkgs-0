From: "Evan Richter" <evanjrichter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/52] gitu: patch unit tests
Date: Sat, 21 Feb 2026 14:28:02 +0000
Message-ID: <492790.patch.2abfc750af6e@nixpkgs.nixlore.dev>
In-Reply-To: <492790@nixpkgs.nixlore.dev>
References: <492790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492790/commits/2abfc750af6efe027420eec56b55afbd95b36c08
X-GitHub-Login: player131007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes #486623
---
 pkgs/by-name/gi/gitu/package.nix              |  4 +++
 pkgs/by-name/gi/gitu/unit-tests-compile.patch | 31 +++++++++++++++++++
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/by-name/gi/gitu/unit-tests-compile.patch

diff --git a/pkgs/by-name/gi/gitu/package.nix b/pkgs/by-name/gi/gitu/package.nix
index 324f8f1c5faf..80380a5789ab 100644
--- a/pkgs/by-name/gi/gitu/package.nix
+++ b/pkgs/by-name/gi/gitu/package.nix
@@ -20,6 +20,10 @@ rustPlatform.buildRustPackage rec {
     hash = "sha256-JNa9foW5z0NrXk5r/Oep20+u7YRhkzMIZQPHlZVifGI=";
   };
 
+  patches = [
+    ./unit-tests-compile.patch
+  ];
+
   cargoHash = "sha256-mQ5xXYVmadmNx57nnJGICZ2dhll+V3PkYK+hwTTfdVE=";
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/gi/gitu/unit-tests-compile.patch b/pkgs/by-name/gi/gitu/unit-tests-compile.patch
new file mode 100644
index 000000000000..fe071adde849
--- /dev/null
+++ b/pkgs/by-name/gi/gitu/unit-tests-compile.patch
@@ -0,0 +1,31 @@
+diff --git i/src/git/parse/status/mod.rs w/src/git/parse/status/mod.rs
+index 5595ca1..8929d79 100644
+--- i/src/git/parse/status/mod.rs
++++ w/src/git/parse/status/mod.rs
+@@ -703,10 +703,12 @@ R  old.rs -> new.rs
+             for c2 in &status_chars {
+                 input.push(*c1);
+                 input.push(*c2);
++                let c1_str = c1.to_string();
++                let c2_str = c2.to_string();
+                 input.push_str(&format!(
+                     " file_{}_{}.txt\n",
+-                    if *c1 == ' ' { "space" } else { &c1.to_string() },
+-                    if *c2 == ' ' { "space" } else { &c2.to_string() }
++                    if *c1 == ' ' { "space" } else { &c1_str },
++                    if *c2 == ' ' { "space" } else { &c2_str }
+                 ));
+                 count += 1;
+             }
+diff --git i/src/tests/remote.rs w/src/tests/remote.rs
+index 7a81a50..0ac14f5 100644
+--- i/src/tests/remote.rs
++++ w/src/tests/remote.rs
+@@ -1,6 +1,6 @@
+ use git2::{Buf, Error, Repository};
+ 
+-use crate::{git::remote::*, repo_setup_clone, setup_clone, tests::helpers::RepoTestContext};
++use crate::{git::remote::*, repo_setup_clone, tests::helpers::RepoTestContext};
+ 
+ use super::*;
+ 
