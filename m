From: "Trent Baldwin" <trent.baldwin@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] WIP: Darwin Patches
Date: Tue, 19 Aug 2025 03:41:40 +0000
Message-ID: <434898.patch.8b4164616e40@nixpkgs.nixlore.dev>
In-Reply-To: <434898@nixpkgs.nixlore.dev>
References: <434898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434898/commits/8b4164616e406712d6ac4ca02d1b52f7df6c57f2
X-GitHub-Login: tbaldwin-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/scuba/darwin.patch | 32 ++++++++++++++++++++++++++++++
 pkgs/by-name/sc/scuba/package.nix  |  8 ++++++--
 2 files changed, 38 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/sc/scuba/darwin.patch

diff --git a/pkgs/by-name/sc/scuba/darwin.patch b/pkgs/by-name/sc/scuba/darwin.patch
new file mode 100644
index 000000000000..ecd4ebaab1dd
--- /dev/null
+++ b/pkgs/by-name/sc/scuba/darwin.patch
@@ -0,0 +1,32 @@
+diff --git a/scubainit/src/main.rs b/scubainit/src/main.rs
+index dc71601..cfc9b64 100644
+--- a/scubainit/src/main.rs
++++ b/scubainit/src/main.rs
+@@ -261,7 +261,7 @@ impl UserInfo {
+ 
+ struct Context {
+     user_info: Option<UserInfo>,
+-    umask: Option<u32>,
++    umask: Option<libc::mode_t>,
+     user_hook: Option<String>,
+     root_hook: Option<String>,
+ }
+diff --git a/scubainit/src/util.rs b/scubainit/src/util.rs
+index bea2f88..02b673a 100644
+--- a/scubainit/src/util.rs
++++ b/scubainit/src/util.rs
+@@ -80,12 +80,12 @@ pub fn pop_env_uint(name: &str) -> Result<Option<u32>> {
+ /// # Errors
+ ///
+ /// This function will return an error if the variable is set, but is not a valid integer string.
+-pub fn pop_env_octal(name: &str) -> Result<Option<u32>> {
++pub fn pop_env_octal(name: &str) -> Result<Option<libc::mode_t>> {
+     let value_str = match pop_env_str(name) {
+         None => return Ok(None),
+         Some(s) => s,
+     };
+-    let value = u32::from_str_radix(&value_str, 8)
++    let value = libc::mode_t::from_str_radix(&value_str, 8)
+         .with_context(|| format!("Parsing octal integer variable {name}=\"{value_str}\""))?;
+     Ok(Some(value))
+ }
diff --git a/pkgs/by-name/sc/scuba/package.nix b/pkgs/by-name/sc/scuba/package.nix
index af8b00cfcdda..ee3a1e379281 100644
--- a/pkgs/by-name/sc/scuba/package.nix
+++ b/pkgs/by-name/sc/scuba/package.nix
@@ -6,13 +6,13 @@
 }:
 
 let
-  version = "2.14.0";
+  version = "2.14.1";
 
   src = fetchFromGitHub {
     owner = "JonathonReinhart";
     repo = "scuba";
     tag = "v${version}";
-    hash = "sha256-AX70js/bvt88zWJlXpuHIeBsBRfAL4qZjuthPFKSnFI=";
+    hash = "sha256-AbaBTI/gz5lifjMx00sxuUl1MxhYM93iKfGdpHsLjzk=";
   };
 
   # This must be built statically because scuba will execute unknown docker environments
@@ -39,6 +39,10 @@ python3Packages.buildPythonPackage rec {
     pyyaml
   ];
 
+  patches = [
+    ./darwin.patch
+  ];
+
   postPatch = ''
     # Version detection fails
     # Patch in the version instead
