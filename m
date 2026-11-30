From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] re-plistbuddy: support build dir v2 (default with Cargo 1.100)
Date: Mon, 30 Nov 2026 16:22:50 +0000
Message-ID: <595651.patch.60049e61fdac@nixpkgs.nixlore.dev>
In-Reply-To: <595651@nixpkgs.nixlore.dev>
References: <595651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595651/commits/60049e61fdac660335af36391f66d46767eadd4e
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ...r-v2-by-removing-hard-coded-assumpti.patch | 83 +++++++++++++++++++
 pkgs/by-name/re/re-plistbuddy/package.nix     |  6 ++
 2 files changed, 89 insertions(+)
 create mode 100644 pkgs/by-name/re/re-plistbuddy/0001-Support-build-dir-v2-by-removing-hard-coded-assumpti.patch

diff --git a/pkgs/by-name/re/re-plistbuddy/0001-Support-build-dir-v2-by-removing-hard-coded-assumpti.patch b/pkgs/by-name/re/re-plistbuddy/0001-Support-build-dir-v2-by-removing-hard-coded-assumpti.patch
new file mode 100644
index 000000000000..e62e319fdabc
--- /dev/null
+++ b/pkgs/by-name/re/re-plistbuddy/0001-Support-build-dir-v2-by-removing-hard-coded-assumpti.patch
@@ -0,0 +1,83 @@
+diff --git a/tests/integration.rs b/tests/integration.rs
+index fe1f0ac9df..5b6256c2b3 100644
+--- a/tests/integration.rs
++++ b/tests/integration.rs
+@@ -3,14 +3,12 @@ mod utils;
+ use std::process::Command;
+ use std::sync::atomic::{AtomicUsize, Ordering};
+ 
++mod utils;
++
+ static COUNTER: AtomicUsize = AtomicUsize::new(0);
+ 
+ fn binary() -> PathBuf {
+-    let mut path = std::env::current_exe().unwrap();
+-    path.pop(); // remove test binary name
+-    path.pop(); // remove deps/
+-    path.push("PlistBuddy");
+-    path
++    utils::binary_with_name("PlistBuddy")
+ }
+ 
+ fn temp_plist(content: &str) -> PathBuf {
+diff --git a/tests/plutil_integration.rs b/tests/plutil_integration.rs
+index 626de46557..0eb921f0a8 100644
+--- a/tests/plutil_integration.rs
++++ b/tests/plutil_integration.rs
+@@ -3,14 +3,12 @@ mod utils;
+ use std::process::Command;
+ use std::sync::atomic::{AtomicUsize, Ordering};
+ 
++mod utils;
++
+ static COUNTER: AtomicUsize = AtomicUsize::new(0);
+ 
+ fn binary() -> PathBuf {
+-    let mut path = std::env::current_exe().unwrap();
+-    path.pop();
+-    path.pop();
+-    path.push("plutil");
+-    path
++    utils::binary_with_name("plutil")
+ }
+ 
+ fn temp_plist(content: &str) -> PathBuf {
+@@ -920,13 +918,7 @@ fn plutil_reads_plistbuddy_output() {
+ </plist>"#,
+     );
+     // Modify with PlistBuddy
+-    let pb = {
+-        let mut p = std::env::current_exe().unwrap();
+-        p.pop();
+-        p.pop();
+-        p.push("PlistBuddy");
+-        p
+-    };
++    let pb = utils::binary_with_name("PlistBuddy");
+     Command::new(&pb)
+         .args(["-c", "Set :Key modified", f.to_str().unwrap()])
+         .output()
+@@ -1153,13 +1145,7 @@ fn reads_system_binary_plist() {
+ #[test]
+ fn cross_tool_plistbuddy_writes_plutil_reads() {
+     let f = sample_plist();
+-    let pb = {
+-        let mut p = std::env::current_exe().unwrap();
+-        p.pop();
+-        p.pop();
+-        p.push("PlistBuddy");
+-        p
+-    };
++    let pb = utils::binary_with_name("PlistBuddy");
+     Command::new(&pb)
+         .args(["-c", "Add :New string cross-test", f.to_str().unwrap()])
+         .output()
+diff --git a/tests/utils.rs b/tests/utils.rs
+new file mode 100644
+index 0000000000..b0e77c2901
+--- /dev/null
++++ b/tests/utils.rs
+@@ -0,0 +1,3 @@ pub fn binary_with_name(name: &str) -> std::path::PathBuf {
++pub fn binary_with_name(name: &str) -> std::path::PathBuf {
++    std::env::var_os(format!("CARGO_BIN_EXE_{}", name)).unwrap().into()
++}
diff --git a/pkgs/by-name/re/re-plistbuddy/package.nix b/pkgs/by-name/re/re-plistbuddy/package.nix
index d5c215dd00ab..8867b4a2301d 100644
--- a/pkgs/by-name/re/re-plistbuddy/package.nix
+++ b/pkgs/by-name/re/re-plistbuddy/package.nix
@@ -14,6 +14,12 @@ rustPlatform.buildRustPackage rec {
     hash = "sha256-Iumrj0JLpdrS3cg3jAj/Wrbx7PthlCnTuRMYsYdywyw=";
   };
 
+  patches = [
+    # Rust 1.100 changed the layout of `target`, which the integration tests depend on.
+    # Upstream PR: https://github.com/viraptor/re-plistbuddy/pull/1
+    ./0001-Support-build-dir-v2-by-removing-hard-coded-assumpti.patch
+  ];
+
   cargoHash = "sha256-RyHM6CMxdhDJrg6mGt8jQCDLVjt0BiLYswelOHoellw=";
 
   meta = {
