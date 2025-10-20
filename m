From: "aMOPel" <momoPFL@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/45] fetchDenoDeps: extract knowledge about import from lock feature
Date: Mon, 20 Oct 2025 16:53:02 +0000
Message-ID: <453904.patch.bfe7fccd945f@nixpkgs.nixlore.dev>
In-Reply-To: <453904@nixpkgs.nixlore.dev>
References: <453904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453904/commits/bfe7fccd945f5ad690e028eb89d122c4bb89327b
X-GitHub-Login: aMOPel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../import-from-lock-feature.md               | 118 ++++++++++++++++++
 .../fetch-deno-deps/missing-deno-features.md  |  29 -----
 .../deno/fetch-deno-deps/readme.md            |  92 ++------------
 3 files changed, 130 insertions(+), 109 deletions(-)
 create mode 100644 pkgs/build-support/deno/fetch-deno-deps/import-from-lock-feature.md

diff --git a/pkgs/build-support/deno/fetch-deno-deps/import-from-lock-feature.md b/pkgs/build-support/deno/fetch-deno-deps/import-from-lock-feature.md
new file mode 100644
index 000000000000..017159a12e30
--- /dev/null
+++ b/pkgs/build-support/deno/fetch-deno-deps/import-from-lock-feature.md
@@ -0,0 +1,118 @@
+# fetch-deno-deps "import from lock file" feature **Not implemented**
+
+Goals:
+
+- collect knowledge about the "import from lock file" feature in
+  `fetch-deno-deps`
+
+Audience:
+
+- `fetch-deno-deps` maintainers
+
+Required knowledge:
+
+- `readme.md`
+- how nix package maintainers operate on packages, roughly
+- how developers package their own projects with nix, roughly
+
+This file complements the `readme.md` file.
+
+## What is "import from lock file"?
+
+By default, to fetch anything from the internet in Nixpkgs, you need a fixed
+output derivation, which requires an `outputHash` to verify, that the output did
+not change compared to last time.
+
+For a build helper this means, when we want to download the dependencies of a
+package, we need to provide at least one hash.
+
+This is a nuisance, since we need to manually change the hash each time the
+dependencies change. For a package maintained in Nixpkgs it does not occur that
+often, however if the build-helper is used when developing a package, it does.
+
+Since there are usually integrity hashes for packages in lock files, we could
+theoretically just use those, and circumvent having to specify a hash in Nix.
+
+To do that, we need to parse the lock file in Nix. **Mind that this step implies
+IFD**, if the lock-file is not part of the same repo, but is for example fetched
+from a remote repo with `fetchGit`.
+
+With the parsed lock-file, we then create separate FODs one per `(url, hash)`
+pair. Also, we need to collect all those FODs and associate them with enough
+meta information to enable us to transform them into a file structure, that the
+language's package manager will understand.
+
+All the logic to parse the lock-file and fetch the files, **has to be written in
+Nix**.
+
+Creating many FODs can have serious performance implications, since each FOD
+means a new build container and build environment etc. So the disk IO can become
+a bottleneck if this goes into the thousands.
+
+See also:
+- [docs on import from lock feature for `buildNpmPackage`](https://nixos.org/manual/nixpkgs/stable/#javascript-buildNpmPackage-importNpmLock)
+- [source code for `import-npm-lock`](https://github.com/NixOS/nixpkgs/tree/master/pkgs/build-support/node/import-npm-lock)
+
+## "Packaging in nixpkgs" vs "packaging while developing"
+
+There are two different user scenarios to consider:
+
+1. Package maintainers in Nixpkgs, that want to package some remote source code
+   using the build-helper.
+
+   Since they can't use IFD, they can't just fetch the source code in a build
+   and then import that lock file in Nix.
+
+   This usually means, they provide the hash manually.
+
+   Sometimes the remote source code does not have a lock-file. Then they have to
+   generate and vendor the lock file in the Nixpkgs repo.
+
+2. Developers, writing their own language package, that want to package their
+   local code with Nix using the build-helper.
+
+   Developers usually don't care about IFD, but they do care about the nuisance
+   of having to manually change the hash every time they import a new package
+   while developing.
+
+## Summary
+
+So to summarize:
+
+To provide the package maintainers with the functionality they require, we have
+to write the entire logic to parse the lock file and fetch the files, in a way
+that it can be executed inside a derivation, because of the IFD constraint. So
+it can't be written using the Nix language.
+
+And to provide the developers with the functionality they would like, we have to
+write the logic in the Nix language.
+
+So we end up with two implementations, doing basically the same thing but
+slightly different.
+
+## Problems
+
+There are several technical problems, that make it currently impractical to
+build the dependencies without a hash provided in Nix:
+
+1. **Nixpkgs requirements**: The necessity in Nixpkgs to split the "fetch FOD"
+   from the "file transformation step", makes it impossible, since we need to
+   record the response headers in a separate FOD and then transform the files in
+   the another derivation using that information. Since there is no information
+   in the lock file about the headers, we have to copy the headers information
+   to `$out` of the FOD, which changes the hash, so we can't use the hashes from
+   the lock file for all the fetches where we need to record the headers.
+1. **Performance**: JSR's API architecture requires us to create a FOD per file
+   of a dependency (not per package, like NPM). This provides great granular
+   caching, but terrible performance when fetching, since the disc IO quickly
+   gets out of hand, with big JSR packages with hundreds of files. I actually
+   tested this, and a fetch with many jsr dependencies could really take a few
+   minutes, compared to the seconds it takes now.
+1. **Nix compatability**: Type file imports (which are not supported anyway, due
+   to their complexity) cannot work with this feature, since there are no hashes
+   for them in the lock-file, and some type files may only become known in the
+   fetch step.
+1. **Feasibility**: This feature would require a complete reimplementation of
+   all the fetching logic in Nix, which is a lot of effort, due to its
+   complexity. And the maintenance effort would double, which is not desirable,
+   since Deno's dependency cache API is still unstable.
diff --git a/pkgs/build-support/deno/fetch-deno-deps/missing-deno-features.md b/pkgs/build-support/deno/fetch-deno-deps/missing-deno-features.md
index 02fef5418de9..40154472c674 100644
--- a/pkgs/build-support/deno/fetch-deno-deps/missing-deno-features.md
+++ b/pkgs/build-support/deno/fetch-deno-deps/missing-deno-features.md
@@ -90,32 +90,3 @@ mentioned above remain.
 the required type files will only become known in the fetch step.
 
 The other problems mentioned above remain.
-
-## "import from lock file" feature
-
-**Feasibility**: low
-
-**Problems**: There are several technical problems, that make it currently
-impractical to build the dependencies without a hash provided in Nix:
-
-1. **Nixpkgs requirements**: The necessity in Nixpkgs to split the "fetch FOD"
-   from the "file transformation step", makes it impossible, since we need to
-   record the response headers in a separate FOD and then transform the files in
-   the another derivation using that information. Since there is no information
-   in the lock file about the headers, we have to copy the headers information
-   to `$out` of the FOD, which changes the hash, so we can't use the hashes from
-   the lock file for all the fetches where we need to record the headers.
-1. **Performance**: JSR's API architecture requires us to create a FOD per file
-   of a dependency (not per package, like NPM). This provides great granular
-   caching, but terrible performance when fetching, since the disc IO quickly
-   gets out of hand, with big JSR packages with hundreds of files. I actually
-   tested this, and a fetch with many jsr dependencies could really take a few
-   minutes, compared to the seconds it takes now.
-1. **Nix compatability**: Type file imports (which are not supported anyway, due
-   to their complexity) cannot work with this feature, since there are no hashes
-   for them in the lock-file, and some type files may only become known in the
-   fetch step.
-1. **Feasibility**: This feature would require a complete reimplementation of
-   all the fetching logic in Nix, which is a lot of effort, due to its
-   complexity. And the maintenance effort would double, which is not desirable,
-   since Deno's dependency cache API is still unstable.
diff --git a/pkgs/build-support/deno/fetch-deno-deps/readme.md b/pkgs/build-support/deno/fetch-deno-deps/readme.md
index d6b2c06f85da..60fe9f379577 100644
--- a/pkgs/build-support/deno/fetch-deno-deps/readme.md
+++ b/pkgs/build-support/deno/fetch-deno-deps/readme.md
@@ -8,6 +8,13 @@ Audience:
 
 - `fetch-deno-deps` maintainers
 
+Related files:
+
+- `./import-from-lock-feature.md`: information about the import-from-lock feature
+- `./missing-deno-features.md`: information about the
+
+## Intro
+
 Deno's dependency cache API is very complex and obscure. It requires a lot of
 research and some reverse engineering to figure it all out.
 
@@ -712,9 +719,9 @@ To do this, we need to decouple the fetching step from all the other
 language-specific logic, so that a change to any format the package manager
 uses, does not require a change to the hash of the FOD.
 
-#### Import from derivation (IFD) and "import from lock file" feature
+#### IFD-free build
 
-##### What is IFD?
+##### What is IFD (Import from derivation)?
 
 <https://nix.dev/manual/nix/2.23/language/import-from-derivation>
 
@@ -733,82 +740,9 @@ aiming for an IFD-free build.
 The derivation containing the fetched files, then is an input to the derivation
 building the package.
 
-##### What is "import from lock file"?
-
-By default, to fetch anything from the internet in Nixpkgs, you need a fixed
-output derivation, which requires an `outputHash` to verify, that the output did
-not change compared to last time.
-
-For a build helper this means, when we want to download the dependencies of a
-package, we need to provide at least one hash.
-
-This is a nuisance, since we need to manually change the hash each time the
-dependencies change. For a package maintained in Nixpkgs it does not occur that
-often, however if the build-helper is used when developing a package, it does.
-
-Since there are usually integrity hashes for packages in lock files, we could
-theoretically just use those, and circumvent having to specify a hash in Nix.
-
-To do that, we need to parse the lock file in Nix. Mind that this step implies
-IFD, if the lock-file is not part of the same repo, but is for example fetched
-from a remote repo with `fetchGit`.
-
-With the parsed lock-file, we then create separate FODs one per `(url, hash)`
-pair. Also, we need to collect all those FODs and associate them with enough
-meta information to enable us to transform them into a file structure, that the
-language's package manager will understand.
-
-All the logic to parse the lock-file and fetch the files, **has to be written in
-Nix**.
-
-Creating many FODs can have serious performance implications, since each FOD
-means a new build container and build environment etc. So the disk IO can become
-a bottleneck if this goes into the thousands.
-
-##### "Packaging in nixpkgs" vs "packaging while developing"
-
-There are two different user scenarios to consider:
-
-1. Package maintainers in Nixpkgs, that want to package some remote source code
-   using the build-helper.
-
-   Since they can't use IFD, they can't just fetch the source code in a build
-   and then import that lock file in Nix.
-
-   This usually means, they provide the hash manually.
-
-   Sometimes the remote source code does not have a lock-file. Then they have to
-   generate and vendor the lock file in the Nixpkgs repo.
-
-2. Developers, writing their own language package, that want to package their
-   local code with Nix using the build-helper.
-
-   Developers usually don't care about IFD, but they do care about the nuisance
-   of having to manually change the hash every time they import a new package
-   while developing.
-
-##### Summary
-
-So to summarize:
-
-To provide the package maintainers with the functionality they require, we have
-to write the entire logic to parse the lock file and fetch the files, in a way
-that it can be executed inside a derivation, because of the IFD constraint. So
-it can't be written using the Nix language.
-
-And to provide the developers with the functionality they would like, we have to
-write the logic in the Nix language.
-
-So we end up with two implementations, doing basically the same thing but
-slightly different.
-
 ### Abstract approach
 
-As explained in
-["import from lock file" feature](#import-from-lock-file-feature), that feature
-is not implemented.
-
-So according to our constraints, we end up with this architecture:
+According to our constraints, we end up with this architecture:
 
 ![architecture diagram](./builder-architecture.drawio.svg)
 
@@ -844,6 +778,8 @@ The file structure transformation step happens during the package build to avoid
 having to cache the same files twice, once from step 2 and once from step 3.
 This is important to reduce load on the nixpkgs cache servers.
 
+However, we also provide a way to build a derivation containing just step 3.
+
 ### Concrete implementation
 
 Each of the 3 steps:
@@ -920,7 +856,3 @@ For the `npm:` packages, a TypeScript file is used.
 
 The `npm:` packages are downloaded as `.tgz` files and have to be extracted in
 this step.
-
-## "import from lock file" feature **Not implemented**
-
-It's currently not feasible to have an "import from lock file" functionality.
