From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] make-initrd-ng: tune is_glibc_runtime
Date: Sun, 25 Oct 2026 15:04:31 +0000
Message-ID: <578841.patch.77325802913a@nixpkgs.nixlore.dev>
In-Reply-To: <578841@nixpkgs.nixlore.dev>
References: <578841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578841/commits/77325802913a1412d9bc38b423db246759b67723
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/build-support/kernel/make-initrd-ng/src/main.rs | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/build-support/kernel/make-initrd-ng/src/main.rs b/pkgs/build-support/kernel/make-initrd-ng/src/main.rs
index b217522f6cba..d190511fb683 100644
--- a/pkgs/build-support/kernel/make-initrd-ng/src/main.rs
+++ b/pkgs/build-support/kernel/make-initrd-ng/src/main.rs
@@ -162,11 +162,10 @@ fn add_dependencies<P: AsRef<Path> + AsRef<OsStr> + std::fmt::Debug>(
             // in the initrd: the linker via elf.interpreter above, and libc via
             // at least one binary's rpath. Suppress these known-benign cases.
             // See also: the ld*.so.? skip in stage-1.nix findLibs.
-            let is_glibc_runtime = sonames.len() == 1 && {
-                let soname = &sonames[0];
-                (soname.starts_with("ld-") && soname.contains(".so"))
-                    || soname.starts_with("libc.so")
-            };
+            let is_glibc_runtime = matches!(
+                sonames.as_slice(),
+                [s] if (s.starts_with("ld-") && s.contains(".so")) || s.starts_with("libc.so")
+            );
 
             if !is_glibc_runtime {
                 eprintln!(
