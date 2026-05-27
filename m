From: "Zack Weinberg" <zack@owlfolio.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] make-initrd-ng: don't error out if a copy source is nonexistent
Date: Wed, 27 May 2026 16:19:58 +0000
Message-ID: <524907.patch.0a8aff9c1dad@nixpkgs.nixlore.dev>
In-Reply-To: <524907@nixpkgs.nixlore.dev>
References: <524907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524907/commits/0a8aff9c1dade7629a05b5cdbff6efe6510cddfd
X-GitHub-Login: zackw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If the source of something that we normally copy into the initrd doesn't
exist, or one of its parent directories doesn't exist, don't error out.
Instead, assume this means that thing, whatever it is, isn't needed in
the system configuration whose initrd we are constructing; skip that
path and go on.

A concrete example of a system configuration that will currently fail to
build without this change is

```
  boot.kernelPackages = pkgs.linuxPackagesFor (pkgs.linuxManualConfig {
    inherit (pkgs.linuxKernel.packageAliases.linux_default.kernel)
      src version modDirVersion;
    configfile = ./monolithic.kconf;
  });
```

where `monolithic.kconf` specifies `CONFIG_MODULES=n`.  The modules-shrunk
package for a monolithic kernel is completely empty -- not even an empty
`lib/modules` directory -- so, without this change, make-initrd-ng barfs
because it always tries to copy `/lib/modules` into the initrd.

(Arguably, make-initrd-ng should instead notice when it's working with a
monolithic kernel and should skip trying to copy the contents of
modules-shrunk; but *I* would argue that the empty modules-shrunk *is*
sufficient notification that the kernel is monolithic, and therefore,
this *is* noticing and skipping it.)
---
 .../kernel/make-initrd-ng/src/main.rs         | 20 ++++++++++++++++---
 1 file changed, 17 insertions(+), 3 deletions(-)

diff --git a/pkgs/build-support/kernel/make-initrd-ng/src/main.rs b/pkgs/build-support/kernel/make-initrd-ng/src/main.rs
index b04e546d388a..ce457fcad8b3 100644
--- a/pkgs/build-support/kernel/make-initrd-ng/src/main.rs
+++ b/pkgs/build-support/kernel/make-initrd-ng/src/main.rs
@@ -3,6 +3,7 @@ use std::env;
 use std::ffi::{OsStr, OsString};
 use std::fs;
 use std::hash::Hash;
+use std::io::ErrorKind;
 use std::iter::FromIterator;
 use std::os::unix;
 use std::path::{Component, Path, PathBuf};
@@ -247,9 +248,22 @@ fn handle_path(
             Component::Normal(name) => {
                 target.push(name);
                 source.push(name);
-                let typ = fs::symlink_metadata(&source)
-                    .wrap_err_with(|| format!("failed to get symlink metadata for {:?}", source))?
-                    .file_type();
+                let typ = match fs::symlink_metadata(&source) {
+                    Ok(md) => md.file_type(),
+                    Err(e) => {
+                        // If `source` doesn't exist, this is not an error.
+                        // It just means whatever we were trying to copy is
+                        // not needed in this system configuration.  Abandon
+                        // processing of the rest of the path.
+                        if e.kind() == ErrorKind::NotFound {
+                            break;
+                        }
+                        return Err(e).wrap_err(
+                            format!("failed to get symlink metadata for {:?}", source)
+                        );
+                    }
+                };
+
                 if typ.is_file() && !target.exists() {
                     copy_file(&source, &target, &p.dlopen, queue)?;
 
