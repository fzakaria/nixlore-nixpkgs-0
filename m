From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prefetch-npm-deps: support file: scheme for dependencies
Date: Wed, 11 Mar 2026 02:33:01 +0000
Message-ID: <484423.rc2915506132@nixpkgs.nixlore.dev>
In-Reply-To: <484423.patch.2c5281616010@nixpkgs.nixlore.dev>
References: <484423@nixpkgs.nixlore.dev> <484423.patch.2c5281616010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484423#discussion_r2915506132
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/prefetch-npm-deps/src/parse/mod.rs b/pkgs/build-support/node/prefetch-npm-deps/src/parse/mod.rs

An alternative implementation would be to change `Package:from_lock` to return `anyhow:Result<Option<Package>>` instead, as to signal the package should be ignored when `Ok(None)`.
This simplifies the rest of the code as well, but I didn't want to change the function signature without further discussion.

EDIT: proposed changes:
```diff
diff --git a/pkgs/build-support/node/prefetch-npm-deps/src/main.rs b/pkgs/build-support/node/prefetch-npm-deps/src/main.rs
index 55f66f6d164f41..30b93b53cb8780 100644
--- a/pkgs/build-support/node/prefetch-npm-deps/src/main.rs
+++ b/pkgs/build-support/node/prefetch-npm-deps/src/main.rs
@@ -449,11 +449,6 @@ fn main() -> anyhow::Result<()> {

     // Fetch and cache tarballs
     packages.into_par_iter().try_for_each(|package| {
-        if package.is_local() {
-            // local packages (e.g., `file:` scheme) do not need to be cached as they are already
-            // available locally
-            return Ok::<_, anyhow::Error>(());
-        }
         let tarball = package
             .tarball()
             .map_err(|e| anyhow!("couldn't fetch {} at {}: {e:?}", package.name, package.url))?;
diff --git a/pkgs/build-support/node/prefetch-npm-deps/src/parse/mod.rs b/pkgs/build-support/node/prefetch-npm-deps/src/parse/mod.rs
index 9d4b0b2a1f8e60..6f76dd7f59df9a 100644
--- a/pkgs/build-support/node/prefetch-npm-deps/src/parse/mod.rs
+++ b/pkgs/build-support/node/prefetch-npm-deps/src/parse/mod.rs
@@ -25,10 +25,10 @@ pub fn lockfile(
     let mut packages = lock::packages(content)
         .context("failed to extract packages from lockfile")?
         .into_par_iter()
-        .map(|p| {
+        .filter_map(|p| {
             let n = p.name.clone().unwrap();

-            Package::from_lock(p).with_context(|| format!("failed to parse data for {n}"))
+            Package::from_lock(p).with_context(|| format!("failed to parse data for {n}")).transpose()
         })
         .collect::<anyhow::Result<Vec<_>>>()?;

@@ -46,7 +46,7 @@ pub fn lockfile(
     {
         let dir = match &pkg.specifics {
             Specifics::Git { workdir } => workdir,
-            Specifics::Registry { .. } | Specifics::Local => unimplemented!(),
+            Specifics::Registry { .. } => unimplemented!(),
         };

         let path = dir.path().join("package");
@@ -121,11 +121,10 @@ pub struct Package {
 enum Specifics {
     Registry { integrity: lock::Hash },
     Git { workdir: TempDir },
-    Local,
 }

 impl Package {
-    fn from_lock(pkg: lock::Package) -> anyhow::Result<Package> {
+    fn from_lock(pkg: lock::Package) -> anyhow::Result<Option<Package>> {
         let mut resolved = match pkg
             .resolved
             .expect("at this point, packages should have URLs")
@@ -134,6 +133,10 @@ impl Package {
             UrlOrString::String(_) => panic!("at this point, all packages should have URLs"),
         };

+        if resolved.scheme() == "file" {
+            return Ok(None);
+        }
+
         let specifics = match get_hosted_git_url(&resolved)? {
             Some(hosted) => {
                 let body = util::get_url_body_with_retry(&hosted)?;
@@ -166,7 +169,6 @@ impl Package {

                 Specifics::Git { workdir }
             }
-            None if resolved.scheme() == "file" => Specifics::Local,
             None => Specifics::Registry {
                 integrity: pkg
                     .integrity
@@ -176,16 +178,12 @@ impl Package {
             },
         };

-        Ok(Package {
+        Ok(Some(Package {
             name: pkg.name.unwrap(),
             version: pkg.version,
             url: resolved,
             specifics,
-        })
-    }
-
-    pub fn is_local(&self) -> bool {
-        matches!(self.specifics, Specifics::Local)
+        }))
     }

     pub fn tarball(&self) -> anyhow::Result<Vec<u8>> {
@@ -208,14 +206,13 @@ impl Package {
                 .arg("package")
                 .output()?
                 .stdout),
-            Specifics::Local => Err(anyhow!("cannot get tarball of local dependency")),
         }
     }

     pub fn integrity(&self) -> Option<&lock::Hash> {
         match &self.specifics {
             Specifics::Registry { integrity } => Some(integrity),
-            Specifics::Git { .. } | Specifics::Local => None,
+            Specifics::Git { .. } => None,
         }
     }
 }
```
