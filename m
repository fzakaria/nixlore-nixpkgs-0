From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] servo: mark broken
Date: Sat, 04 Oct 2025 10:02:21 +0000
Message-ID: <448493.patch.61ae5ba17881@nixpkgs.nixlore.dev>
In-Reply-To: <448493@nixpkgs.nixlore.dev>
References: <448493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448493/commits/61ae5ba17881d71590c52717311d95965df6744c
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current version broke in a Rust upgrade and newer versions fail to
build mozjs-sys, because our cargo fetcher leaves a Cargo.toml with
template vars around, which the mozjs-sys build process finds and
subsequently chokes on:

```
called `Result::unwrap()` on an `Err` value: CargoMetadata {
  stderr: "error: failed to get `encoding_c` as a dependency of package `mozjs_sys v0.140.0-3 (/build/servo-0-unstable-2025-10-04-vendor/mozjs_sys-0.140.0-3)`

Caused by:
  failed to load source for dependency `encoding_c`

Caused by:
  Unable to update registry `crates-io`

Caused by:
  failed to update replaced source registry `crates-io`

Caused by:
  failed to read root of directory source: /build/servo-0-unstable-2025-10-04-vendor/@vendor@

Caused by:
  No such file or directory (os error 2)""
```
---
 pkgs/by-name/se/servo/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/se/servo/package.nix b/pkgs/by-name/se/servo/package.nix
index 16861c468554..c6b69dc98503 100644
--- a/pkgs/by-name/se/servo/package.nix
+++ b/pkgs/by-name/se/servo/package.nix
@@ -159,6 +159,7 @@ rustPlatform.buildRustPackage {
   };
 
   meta = {
+    broken = true; # cargo fetcher leaves invalid Cargo.toml around, which breaks mozjs-sys build
     description = "Embeddable, independent, memory-safe, modular, parallel web rendering engine";
     homepage = "https://servo.org";
     license = lib.licenses.mpl20;
