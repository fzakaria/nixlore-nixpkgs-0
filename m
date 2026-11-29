From: "Vincenzo Mantova" <1962985+xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] latexml-oxide: 0.7.6 -> 0.8.0
Date: Sun, 29 Nov 2026 15:18:04 +0000
Message-ID: <595079.patch.648b0b6350f4@nixpkgs.nixlore.dev>
In-Reply-To: <595079@nixpkgs.nixlore.dev>
References: <595079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595079/commits/648b0b6350f462101f8ce36c224613658c72f0c1
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit af57b2ea2c26108d2aaced7b063b991dce5d4ff3)
---
 .../la/latexml-oxide/dumps-in-share.patch     | 28 +++++++++----------
 pkgs/by-name/la/latexml-oxide/package.nix     |  6 ++--
 2 files changed, 17 insertions(+), 17 deletions(-)

diff --git a/pkgs/by-name/la/latexml-oxide/dumps-in-share.patch b/pkgs/by-name/la/latexml-oxide/dumps-in-share.patch
index f02551aebda6..dc2a098e80cd 100644
--- a/pkgs/by-name/la/latexml-oxide/dumps-in-share.patch
+++ b/pkgs/by-name/la/latexml-oxide/dumps-in-share.patch
@@ -1,6 +1,6 @@
 --- a/build.rs
 +++ b/build.rs
-@@ -262,7 +262,7 @@ fn resolve_dump_path(prefer: Option<u32>) -> Option<(std::path::PathBuf, u32)> {
+@@ -285,7 +285,7 @@ fn resolve_dump_path(prefer: Option<u32>) -> Option<(std::path::PathBuf, u32)> {
      }}
    }}
    // 2. Directory override — pick best versioned dump in that dir.
@@ -12,22 +12,22 @@
 --- a/src/latex.rs
 +++ b/src/latex.rs
 @@ -16,7 +16,7 @@ use crate::prelude::*;
- 
- // Process-once cached env vars (see WISDOM #56 — getenv hot-path race).
- static DUMP_PATH: Lazy<Option<String>> = Lazy::new(|| std::env::var("LATEXML_DUMP_PATH").ok());
--static DUMP_DIR: Lazy<Option<String>> = Lazy::new(|| std::env::var("LATEXML_DUMP_DIR").ok());
-+static DUMP_DIR: Lazy<Option<String>> = Lazy::new(|| std::env::var("LATEXML_DUMP_DIR").ok().or(Some(concat!(env!("out"),"/share/latexml-oxide/resources/dumps").to_owned())));
- static INI_MODE: Lazy<bool> = Lazy::new(|| std::env::var_os("LATEXML_INI_MODE").is_some());
- static NODUMP: Lazy<bool> = Lazy::new(|| std::env::var_os("LATEXML_NODUMP").is_some());
+ static DUMP_PATH: LazyLock<Option<String>> =
+   LazyLock::new(|| std::env::var("LATEXML_DUMP_PATH").ok());
+ static DUMP_DIR: LazyLock<Option<String>> =
+-  LazyLock::new(|| std::env::var("LATEXML_DUMP_DIR").ok());
++  LazyLock::new(|| std::env::var("LATEXML_DUMP_DIR").ok().or(Some(concat!(env!("out"),"/share/latexml-oxide/resources/dumps").to_owned())));
+ static INI_MODE: LazyLock<bool> = LazyLock::new(|| std::env::var_os("LATEXML_INI_MODE").is_some());
+ static NODUMP: LazyLock<bool> = LazyLock::new(|| std::env::var_os("LATEXML_NODUMP").is_some());
  
 --- a/src/plain_dump.rs
 +++ b/src/plain_dump.rs
-@@ -36,7 +36,7 @@ const DEV_DUMPS_DIR: &str = concat!(env!("CARGO_MANIFEST_DIR"), "/../resources/d
- static NODUMP: Lazy<bool> = Lazy::new(|| std::env::var_os("LATEXML_NODUMP").is_some());
- static PLAIN_DUMP_PATH: Lazy<Option<String>> =
-   Lazy::new(|| std::env::var("LATEXML_PLAIN_DUMP_PATH").ok());
--static DUMP_DIR: Lazy<Option<String>> = Lazy::new(|| std::env::var("LATEXML_DUMP_DIR").ok());
-+static DUMP_DIR: Lazy<Option<String>> = Lazy::new(|| std::env::var("LATEXML_DUMP_DIR").ok().or(Some(concat!(env!("out"),"/share/latexml-oxide/resources/dumps").to_owned())));
+@@ -42,7 +42,7 @@ static NODUMP: LazyLock<bool> = LazyLock::new(|| std::env::var_os("LATEXML_NODUM
+ static PLAIN_DUMP_PATH: LazyLock<Option<String>> =
+   LazyLock::new(|| std::env::var("LATEXML_PLAIN_DUMP_PATH").ok());
+ static DUMP_DIR: LazyLock<Option<String>> =
+-  LazyLock::new(|| std::env::var("LATEXML_DUMP_DIR").ok());
++  LazyLock::new(|| std::env::var("LATEXML_DUMP_DIR").ok().or(Some(concat!(env!("out"),"/share/latexml-oxide/resources/dumps").to_owned())));
  
  pub fn load_definitions() -> Result<()> {
    if *NODUMP {
diff --git a/pkgs/by-name/la/latexml-oxide/package.nix b/pkgs/by-name/la/latexml-oxide/package.nix
index a9f10f4725c8..38de8e49187b 100644
--- a/pkgs/by-name/la/latexml-oxide/package.nix
+++ b/pkgs/by-name/la/latexml-oxide/package.nix
@@ -15,15 +15,15 @@ rustPlatform.buildRustPackage (finalAttrs: {
   __structuredAttrs = true;
 
   pname = "latexml-oxide";
-  version = "0.7.6";
+  version = "0.8.0";
 
   src = fetchCrate {
     inherit (finalAttrs) version;
     pname = "latexml";
-    hash = "sha256-2OIQ8gv0wSJEk1QNKHYQOOXbzfilW45WX9bzHKOSu7c=";
+    hash = "sha256-yQfdhPfq7rdLJ8XQkEsczAcW5Kk6dJ0JT9UVMIRmpfc=";
   };
 
-  cargoHash = "sha256-1/4kIhPY03eX8stbkeDu8P7BBJ+W9k5jgx9YWG4/dx4=";
+  cargoHash = "sha256-Vx2PvAfl9//UkwMEsq3uYoBhiPFU+/3L/kYmcmkM9w8=";
 
   postPatch = ''
     patch -d "$cargoDepsCopy"/source-registry-0/latexml_engine-* -p1 < "${./dumps-in-share.patch}"
