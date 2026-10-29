From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 045/100] make-initrd-ng: inline find_library
Date: Thu, 29 Oct 2026 06:09:36 +0000
Message-ID: <580394.patch.70cffbcf427b@nixpkgs.nixlore.dev>
In-Reply-To: <580394@nixpkgs.nixlore.dev>
References: <580394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580394/commits/70cffbcf427b477a58f38a2b61967bb13bd29fd9
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 .../kernel/make-initrd-ng/src/main.rs         | 25 +++++--------------
 1 file changed, 6 insertions(+), 19 deletions(-)

diff --git a/pkgs/build-support/kernel/make-initrd-ng/src/main.rs b/pkgs/build-support/kernel/make-initrd-ng/src/main.rs
index 00567a96dcc1..b217522f6cba 100644
--- a/pkgs/build-support/kernel/make-initrd-ng/src/main.rs
+++ b/pkgs/build-support/kernel/make-initrd-ng/src/main.rs
@@ -80,23 +80,6 @@ impl<T: Clone + Eq + Hash> NonRepeatingQueue<T> {
     }
 }
 
-fn find_library(
-    sonames: &[String],
-    rpaths: &[Box<Path>],
-    is_available: impl Fn(&Path) -> bool,
-) -> Option<PathBuf> {
-    for soname in sonames {
-        for rpath in rpaths {
-            let library = rpath.join(soname);
-            if is_available(&library) {
-                return Some(library);
-            }
-        }
-    }
-
-    None
-}
-
 fn add_dependencies<P: AsRef<Path> + AsRef<OsStr> + std::fmt::Debug>(
     source: P,
     elf: Elf,
@@ -162,10 +145,14 @@ fn add_dependencies<P: AsRef<Path> + AsRef<OsStr> + std::fmt::Debug>(
         .map(|s| vec![s.to_string()])
         .chain(dlopen_libraries)
     {
-        if let Some(library) = find_library(&sonames, &rpaths_as_path, Path::exists) {
+        let library = sonames
+            .iter()
+            .flat_map(|soname| rpaths_as_path.iter().map(move |path| path.join(soname)))
+            .find(|lib| lib.exists());
+        if let Some(lib) = library {
             // No need to recurse. The queue will bring it back round.
             queue.push_back(StorePath {
-                path: library.into_boxed_path(),
+                path: lib.into_boxed_path(),
                 dlopen: dlopen.clone(),
             });
         } else {
