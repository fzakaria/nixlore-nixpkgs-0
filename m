From: "Jon Gjengset" <jon@thesquareplanet.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] feat: make npm dep fetch consistency error more helpful
Date: Wed, 04 Mar 2026 19:24:52 +0000
Message-ID: <496663.patch.5d5594547ec4@nixpkgs.nixlore.dev>
In-Reply-To: <496663@nixpkgs.nixlore.dev>
References: <496663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496663/commits/5d5594547ec41fbf565177baf0e075c342f7eab9
X-GitHub-Login: jonhoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously, this would simply error with
```
thread 'main' (8933822) panicked at src/main.rs:79:34:
dependency should have a hash
```
which isn't _super_ helpful.

With this change it will at least print out the package that is missing a cache hash.
---
 pkgs/build-support/node/prefetch-npm-deps/src/main.rs | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/node/prefetch-npm-deps/src/main.rs b/pkgs/build-support/node/prefetch-npm-deps/src/main.rs
index 2882aee9ec20..a8f940b22c66 100644
--- a/pkgs/build-support/node/prefetch-npm-deps/src/main.rs
+++ b/pkgs/build-support/node/prefetch-npm-deps/src/main.rs
@@ -250,7 +250,9 @@ fn fixup_lockfile(
                     } else if let Some(cache_hashes) = cache {
                         let cache_hash = cache_hashes
                             .get(resolved)
-                            .expect("dependency should have a hash");
+                            .unwrap_or_else(|| {
+                                panic!("dependency '{resolved}' should have a hash")
+                            });
 
                         if integrity != cache_hash {
                             fixed = true;
@@ -300,7 +302,9 @@ fn fixup_v1_deps(
             } else if let Some(cache_hashes) = cache {
                 let cache_hash = cache_hashes
                     .get(resolved)
-                    .expect("dependency should have a hash");
+                    .unwrap_or_else(|| {
+                        panic!("dependency '{resolved}' should have a hash")
+                    });
 
                 if integrity != cache_hash {
                     *fixed = true;
