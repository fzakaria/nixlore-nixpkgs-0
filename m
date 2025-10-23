From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] various: point Nix manual to nix.dev
Date: Thu, 23 Oct 2025 06:35:45 +0000
Message-ID: <454790.patch.ddb71e461a70@nixpkgs.nixlore.dev>
In-Reply-To: <454790@nixpkgs.nixlore.dev>
References: <454790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454790/commits/ddb71e461a70d235d10bc9e9ca92ff70d54c6224
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Automated with:
    rg --hidden -l -0 'nixos.org/nix/manual' | xargs --null sed -i --regexp-extended -e '/nixos.org\/nix\/manual/s/(nixos.org)\/(nix)\/(manual)(\/index.html)?/nix.dev\/\3\/\2\/stable/g'
    rg --hidden -l -0 'nixos.org/manual/nix' | xargs --null sed -i -e 's#nixos.org/manual/nix/#nix.dev/manual/nix/#g'
---
 CONTRIBUTING.md                               |  4 +-
 README.md                                     |  2 +-
 doc/README.md                                 |  2 +-
 doc/build-helpers.md                          |  2 +-
 doc/build-helpers/fetchers.chapter.md         | 40 +++++++++----------
 .../images/binarycache.section.md             |  4 +-
 .../images/dockertools.section.md             | 10 ++---
 doc/build-helpers/testers.chapter.md          |  2 +-
 .../trivial-build-helpers.chapter.md          | 12 +++---
 doc/interoperability/cyclonedx.md             |  6 +--
 doc/languages-frameworks/haskell.section.md   |  2 +-
 doc/languages-frameworks/index.md             |  8 ++--
 doc/languages-frameworks/maven.section.md     |  2 +-
 doc/languages-frameworks/nim.section.md       |  2 +-
 doc/languages-frameworks/python.section.md    |  2 +-
 doc/languages-frameworks/ruby.section.md      |  2 +-
 doc/languages-frameworks/rust.section.md      |  2 +-
 doc/manpage-urls.json                         |  4 +-
 doc/module-system/module-system.chapter.md    |  2 +-
 doc/preface.chapter.md                        |  2 +-
 doc/stdenv/meta.chapter.md                    |  2 +-
 doc/stdenv/passthru.chapter.md                |  2 +-
 doc/stdenv/stdenv.chapter.md                  |  8 ++--
 doc/using/overlays.chapter.md                 |  2 +-
 lib/attrsets.nix                              |  8 ++--
 lib/customisation.nix                         |  2 +-
 lib/fileset/README.md                         |  2 +-
 lib/fileset/default.nix                       | 20 +++++-----
 lib/fixed-points.nix                          |  2 +-
 lib/lists.nix                                 |  4 +-
 lib/meta.nix                                  |  2 +-
 lib/path/README.md                            |  4 +-
 lib/path/default.nix                          | 12 +++---
 lib/sources.nix                               |  2 +-
 .../configuration/config-file.section.md      |  2 +-
 .../configuration/config-syntax.chapter.md    |  2 +-
 .../customizing-packages.section.md           |  2 +-
 .../manual/development/assertions.section.md  |  2 +-
 .../running-nixos-tests.section.md            |  4 +-
 .../development/writing-modules.chapter.md    |  2 +-
 .../installation/changing-config.chapter.md   |  2 +-
 .../installing-from-other-distro.section.md   |  2 +-
 nixos/doc/manual/preface.md                   |  2 +-
 .../manual/release-notes/rl-1404.section.md   |  2 +-
 .../manual/release-notes/rl-1603.section.md   |  2 +-
 .../manual/release-notes/rl-1803.section.md   |  2 +-
 .../manual/release-notes/rl-1809.section.md   |  2 +-
 .../manual/release-notes/rl-1909.section.md   |  2 +-
 .../manual/release-notes/rl-2205.section.md   | 10 ++---
 .../manual/release-notes/rl-2211.section.md   |  2 +-
 .../manual/release-notes/rl-2305.section.md   |  2 +-
 .../manual/release-notes/rl-2311.section.md   |  4 +-
 .../manual/release-notes/rl-2405.section.md   |  2 +-
 nixos/modules/config/nix.nix                  |  2 +-
 nixos/modules/services/misc/nix-gc.nix        |  2 +-
 pkgs/README.md                                |  4 +-
 pkgs/build-support/fetchgit/default.nix       |  2 +-
 pkgs/build-support/fetchurl/default.nix       |  2 +-
 .../replace-vars/replace-vars-with.nix        |  2 +-
 .../replace-vars/replace-vars.nix             |  2 +-
 pkgs/stdenv/generic/make-derivation.nix       |  8 ++--
 pkgs/test/auto-patchelf-hook/package.nix      |  2 +-
 62 files changed, 130 insertions(+), 130 deletions(-)

diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
index fb3e3182c734..1d3b574ea7db 100644
--- a/CONTRIBUTING.md
+++ b/CONTRIBUTING.md
@@ -55,7 +55,7 @@ This section describes how changes can be proposed with a pull request (PR).
 
    To avoid potentially having to download and build many derivations, you can base on a specific [Git commit](https://www.git-scm.com/docs/gitglossary#def_commit) instead:
    - The commit of the latest `nixpkgs-unstable` channel, available [here](https://channels.nixos.org/nixpkgs-unstable/git-revision).
-   - The commit of a local Nixpkgs downloaded using [nix-channel](https://nixos.org/manual/nix/stable/command-ref/nix-channel), available using `nix-instantiate --eval --expr '(import <nixpkgs/lib>).trivial.revisionWithDefault null'`
+   - The commit of a local Nixpkgs downloaded using [nix-channel](https://nix.dev/manual/nix/stable/command-ref/nix-channel), available using `nix-instantiate --eval --expr '(import <nixpkgs/lib>).trivial.revisionWithDefault null'`
    - If you're using NixOS, the commit of your NixOS installation, available with `nixos-version --revision`.
 
    You can use this commit instead of `upstream/master` in the above command:
@@ -142,7 +142,7 @@ When a PR is created, it will be pre-populated with some checkboxes.
 When sandbox builds are enabled, Nix will set up an isolated environment for each build process.
 It is used to remove further hidden dependencies set by the build environment, to improve reproducibility.
 This includes access to the network during the build outside of `fetch*` functions and files outside the Nix store.
-Depending on the operating system, access to other resources is blocked as well; see [sandbox](https://nixos.org/manual/nix/stable/command-ref/conf-file#conf-sandbox) in the Nix manual for details.
+Depending on the operating system, access to other resources is blocked as well; see [sandbox](https://nix.dev/manual/nix/stable/command-ref/conf-file#conf-sandbox) in the Nix manual for details.
 
 Please test builds with sandboxing enabled, because it is also used in [Hydra](https://nixos.org/hydra).
 
diff --git a/README.md b/README.md
index ffb95d5c9e96..3c65a9f617c1 100644
--- a/README.md
+++ b/README.md
@@ -20,7 +20,7 @@ It also implements [NixOS](https://nixos.org/nixos/), a purely-functional Linux
 
 * [NixOS Manual](https://nixos.org/manual/nixos/stable) - how to install, configure, and maintain a purely-functional Linux distribution
 * [Nixpkgs Manual](https://nixos.org/manual/nixpkgs/stable/) - contributing to Nixpkgs and using programming-language-specific Nix expressions
-* [Nix Package Manager Manual](https://nixos.org/nix/manual) - how to write Nix expressions (programs), and how to use Nix command line tools
+* [Nix Package Manager Manual](https://nix.dev/manual/nix/stable) - how to write Nix expressions (programs), and how to use Nix command line tools
 
 # Community
 
diff --git a/doc/README.md b/doc/README.md
index 889198bc9e35..9622e4377970 100644
--- a/doc/README.md
+++ b/doc/README.md
@@ -328,7 +328,7 @@ Example of how to use `buildImage` goes here.
 
 ### Function arguments
 
-Use [definition lists](#definition-lists) to document function arguments, and the attributes of such arguments as well as their [types](https://nixos.org/manual/nix/stable/language/values).
+Use [definition lists](#definition-lists) to document function arguments, and the attributes of such arguments as well as their [types](https://nix.dev/manual/nix/stable/language/values).
 For example:
 
 ```markdown
diff --git a/doc/build-helpers.md b/doc/build-helpers.md
index f11deafdc24d..62edb8927b00 100644
--- a/doc/build-helpers.md
+++ b/doc/build-helpers.md
@@ -3,7 +3,7 @@
 A build helper is a function that produces derivations.
 
 :::{.warning}
-This is not to be confused with the [`builder` argument of the Nix `derivation` primitive](https://nixos.org/manual/nix/unstable/language/derivations.html), which refers to the executable that produces the build result, or [remote builder](https://nixos.org/manual/nix/stable/advanced-topics/distributed-builds.html), which refers to a remote machine that could run such an executable.
+This is not to be confused with the [`builder` argument of the Nix `derivation` primitive](https://nix.dev/manual/nix/unstable/language/derivations.html), which refers to the executable that produces the build result, or [remote builder](https://nix.dev/manual/nix/stable/advanced-topics/distributed-builds.html), which refers to a remote machine that could run such an executable.
 :::
 
 Such a function is usually designed to abstract over a typical workflow for a given programming language or framework.
diff --git a/doc/build-helpers/fetchers.chapter.md b/doc/build-helpers/fetchers.chapter.md
index e5ec5f93888b..8e3076f9b75e 100644
--- a/doc/build-helpers/fetchers.chapter.md
+++ b/doc/build-helpers/fetchers.chapter.md
@@ -3,14 +3,14 @@
 Building software with Nix often requires downloading source code and other files from the internet.
 To this end, we use functions that we call _fetchers_, which obtain remote sources via various protocols and services.
 
-Nix provides built-in fetchers such as [`fetchTarball`](https://nixos.org/manual/nix/stable/language/builtins.html#builtins-fetchTarball).
+Nix provides built-in fetchers such as [`fetchTarball`](https://nix.dev/manual/nix/stable/language/builtins.html#builtins-fetchTarball).
 Nixpkgs provides its own fetchers, which work differently:
 
-- A built-in fetcher will download and cache files at evaluation time and produce a [store path](https://nixos.org/manual/nix/stable/glossary#gloss-store-path).
-  A Nixpkgs fetcher will create a ([fixed-output](https://nixos.org/manual/nix/stable/glossary#gloss-fixed-output-derivation)) [derivation](https://nixos.org/manual/nix/stable/glossary#gloss-derivation), and files are downloaded at build time.
-- Built-in fetchers will invalidate their cache after [`tarball-ttl`](https://nixos.org/manual/nix/stable/command-ref/conf-file#conf-tarball-ttl) expires, and will require network activity to check if the cache entry is up to date.
+- A built-in fetcher will download and cache files at evaluation time and produce a [store path](https://nix.dev/manual/nix/stable/glossary#gloss-store-path).
+  A Nixpkgs fetcher will create a ([fixed-output](https://nix.dev/manual/nix/stable/glossary#gloss-fixed-output-derivation)) [derivation](https://nix.dev/manual/nix/stable/glossary#gloss-derivation), and files are downloaded at build time.
+- Built-in fetchers will invalidate their cache after [`tarball-ttl`](https://nix.dev/manual/nix/stable/command-ref/conf-file#conf-tarball-ttl) expires, and will require network activity to check if the cache entry is up to date.
   Nixpkgs fetchers only re-download if the specified hash changes or the store object is not available.
-- Built-in fetchers do not use [substituters](https://nixos.org/manual/nix/stable/command-ref/conf-file#conf-substituters).
+- Built-in fetchers do not use [substituters](https://nix.dev/manual/nix/stable/command-ref/conf-file#conf-substituters).
   Derivations produced by Nixpkgs fetchers will use any configured binary cache transparently.
 
 This significantly reduces the time needed to evaluate Nixpkgs, and allows [Hydra](https://nixos.org/hydra) to retain and re-distribute sources used by Nixpkgs in the [public binary cache](https://cache.nixos.org).
@@ -30,7 +30,7 @@ The following table summarises the differences:
 
 ## Caveats {#chap-pkgs-fetchers-caveats}
 
-Because Nixpkgs fetchers are fixed-output derivations, an [output hash](https://nixos.org/manual/nix/stable/language/advanced-attributes#adv-attr-outputHash) has to be specified, usually indirectly through a `hash` attribute.
+Because Nixpkgs fetchers are fixed-output derivations, an [output hash](https://nix.dev/manual/nix/stable/language/advanced-attributes#adv-attr-outputHash) has to be specified, usually indirectly through a `hash` attribute.
 This hash refers to the derivation output, which can be different from the remote source itself!
 
 This has the following implications that you should be aware of:
@@ -135,7 +135,7 @@ Unless you understand how the fetcher you're using calculates the hash from the
    Fetchers understand both formats.
    Nixpkgs does not standardise on any one format.
 
-   You can convert between hash formats with [`nix-hash`](https://nixos.org/manual/nix/stable/command-ref/nix-hash).
+   You can convert between hash formats with [`nix-hash`](https://nix.dev/manual/nix/stable/command-ref/nix-hash).
 
 5. Extract the hash from a local source archive with `sha256sum`.
    Use `nix-prefetch-url file:///path/to/archive` if you want the custom Nix `base32` hash.
@@ -159,7 +159,7 @@ Here are security considerations for this scenario:
 
 ## Proxy usage {#sec-pkgs-fetchers-proxy}
 
-Nixpkgs fetchers can make use of a http(s) proxy. Each fetcher will automatically inherit proxy-related environment variables (`http_proxy`, `https_proxy`, etc) via [impureEnvVars](https://nixos.org/manual/nix/stable/language/advanced-attributes#adv-attr-impureEnvVars).
+Nixpkgs fetchers can make use of a http(s) proxy. Each fetcher will automatically inherit proxy-related environment variables (`http_proxy`, `https_proxy`, etc) via [impureEnvVars](https://nix.dev/manual/nix/stable/language/advanced-attributes#adv-attr-impureEnvVars).
 
 The environment variable `NIX_SSL_CERT_FILE` is also inherited in fetchers, and can be used to provide a custom certificate bundle to fetchers. This is usually required for a https proxy to work without certificate validation errors.
 
@@ -168,13 +168,13 @@ To use a temporary Tor instance as a proxy for fetching from `.onion` addresses,
 []{#fetchurl}
 ## `fetchurl` {#sec-pkgs-fetchers-fetchurl}
 
-`fetchurl` returns a [fixed-output derivation](https://nixos.org/manual/nix/stable/glossary.html#gloss-fixed-output-derivation) which downloads content from a given URL and stores the unaltered contents within the Nix store.
+`fetchurl` returns a [fixed-output derivation](https://nix.dev/manual/nix/stable/glossary.html#gloss-fixed-output-derivation) which downloads content from a given URL and stores the unaltered contents within the Nix store.
 
 It uses {manpage}`curl(1)` internally, and allows its behaviour to be modified by specifying a few attributes in the argument to `fetchurl` (see the documentation for attributes `curlOpts`, `curlOptsList`, and `netrcPhase`).
 
-The resulting [store path](https://nixos.org/manual/nix/stable/store/store-path) is determined by the hash given to `fetchurl`, and also the `name` (or `pname` and `version`) values.
+The resulting [store path](https://nix.dev/manual/nix/stable/store/store-path) is determined by the hash given to `fetchurl`, and also the `name` (or `pname` and `version`) values.
 
-If neither `name` nor `pname` and `version` are specified when calling `fetchurl`, it will default to using the [basename](https://nixos.org/manual/nix/stable/language/builtins.html#builtins-baseNameOf) of `url` or the first element of `urls`.
+If neither `name` nor `pname` and `version` are specified when calling `fetchurl`, it will default to using the [basename](https://nix.dev/manual/nix/stable/language/builtins.html#builtins-baseNameOf) of `url` or the first element of `urls`.
 If `pname` and `version` are specified, `fetchurl` will use those values and will ignore `name`, even if it is also specified.
 
 ### Inputs {#sec-pkgs-fetchers-fetchurl-inputs}
@@ -217,7 +217,7 @@ If `pname` and `version` are specified, `fetchurl` will use those values and wil
 
 `outputHash` (String; _optional_)
 : Hash of the derivation output of `fetchurl` in the format expected by Nix.
-  See [the documentation on the Nix manual](https://nixos.org/manual/nix/stable/language/advanced-attributes.html#adv-attr-outputHash) for more information about its format.
+  See [the documentation on the Nix manual](https://nix.dev/manual/nix/stable/language/advanced-attributes.html#adv-attr-outputHash) for more information about its format.
 
   :::{.note}
   It is recommended that you use the `hash` attribute instead.
@@ -229,7 +229,7 @@ If `pname` and `version` are specified, `fetchurl` will use those values and wil
 
 `outputHashAlgo` (String; _optional_)
 : Algorithm used to generate the value specified in `outputHash`.
-  See [the documentation on the Nix manual](https://nixos.org/manual/nix/stable/language/advanced-attributes.html#adv-attr-outputHashAlgo) for more information about the values it supports.
+  See [the documentation on the Nix manual](https://nix.dev/manual/nix/stable/language/advanced-attributes.html#adv-attr-outputHashAlgo) for more information about the values it supports.
 
   :::{.note}
   It is recommended that you use the `hash` attribute instead.
@@ -241,7 +241,7 @@ If `pname` and `version` are specified, `fetchurl` will use those values and wil
 
 `sha1` (String; _optional_)
 : SHA-1 hash of the derivation output of `fetchurl` in the format expected by Nix.
-  See [the documentation on the Nix manual](https://nixos.org/manual/nix/stable/language/advanced-attributes.html#adv-attr-outputHash) for more information about its format.
+  See [the documentation on the Nix manual](https://nix.dev/manual/nix/stable/language/advanced-attributes.html#adv-attr-outputHash) for more information about its format.
 
   :::{.note}
   It is recommended that you use the `hash` attribute instead.
@@ -251,7 +251,7 @@ If `pname` and `version` are specified, `fetchurl` will use those values and wil
 
 `sha256` (String; _optional_)
 : SHA-256 hash of the derivation output of `fetchurl` in the format expected by Nix.
-  See [the documentation on the Nix manual](https://nixos.org/manual/nix/stable/language/advanced-attributes.html#adv-attr-outputHash) for more information about its format.
+  See [the documentation on the Nix manual](https://nix.dev/manual/nix/stable/language/advanced-attributes.html#adv-attr-outputHash) for more information about its format.
 
   :::{.note}
   It is recommended that you use the `hash` attribute instead.
@@ -261,7 +261,7 @@ If `pname` and `version` are specified, `fetchurl` will use those values and wil
 
 `sha512` (String; _optional_)
 : SHA-512 hash of the derivation output of `fetchurl` in the format expected by Nix.
-  See [the documentation on the Nix manual](https://nixos.org/manual/nix/stable/language/advanced-attributes.html#adv-attr-outputHash) for more information about its format.
+  See [the documentation on the Nix manual](https://nix.dev/manual/nix/stable/language/advanced-attributes.html#adv-attr-outputHash) for more information about its format.
 
   :::{.note}
   It is recommended that you use the `hash` attribute instead.
@@ -293,7 +293,7 @@ If `pname` and `version` are specified, `fetchurl` will use those values and wil
 
 `recursiveHash` (Boolean; _optional_) []{#sec-pkgs-fetchers-fetchurl-inputs-recursiveHash}
 : If set to `true`, will signal to Nix that the hash given to `fetchurl` was calculated using the `"recursive"` mode.
-  See [the documentation on the Nix manual](https://nixos.org/manual/nix/stable/language/advanced-attributes.html#adv-attr-outputHashMode) for more information about the existing modes.
+  See [the documentation on the Nix manual](https://nix.dev/manual/nix/stable/language/advanced-attributes.html#adv-attr-outputHashMode) for more information about the existing modes.
 
   By default, `fetchurl` uses `"recursive"` mode when the `executable` attribute is set to `true`, so you don't need to specify `recursiveHash` in this case.
 
@@ -339,7 +339,7 @@ If `pname` and `version` are specified, `fetchurl` will use those values and wil
   _Default value_: `null`.
 
 `netrcImpureEnvVars` (List of String; _optional_)
-: If specified, `fetchurl` will add these environment variable names to the list of [impure environment variables](https://nixos.org/manual/nix/stable/language/advanced-attributes.html#adv-attr-impureEnvVars), which will be passed from the environment of the calling user to the builder running the `fetchurl` code.
+: If specified, `fetchurl` will add these environment variable names to the list of [impure environment variables](https://nix.dev/manual/nix/stable/language/advanced-attributes.html#adv-attr-impureEnvVars), which will be passed from the environment of the calling user to the builder running the `fetchurl` code.
 
   This is useful when used with `netrcPhase` to hide any secrets that are used in it, because the script in `netrcPhase` only needs to reference the environment variables with the secrets in them instead.
   However, note that these are called _impure_ variables for a reason:
@@ -380,7 +380,7 @@ If `pname` and `version` are specified, `fetchurl` will use those values and wil
   _Default value:_ `{}`.
 
 `preferLocalBuild` (Boolean; _optional_)
-: This is the same attribute as [defined in the Nix manual](https://nixos.org/manual/nix/stable/language/advanced-attributes.html#adv-attr-preferLocalBuild).
+: This is the same attribute as [defined in the Nix manual](https://nix.dev/manual/nix/stable/language/advanced-attributes.html#adv-attr-preferLocalBuild).
   It is `true` by default because making a remote machine download the content just duplicates network traffic (since the local machine might download the results from the derivation anyway), but this could be useful in cases where network access is restricted on local machines.
 
   _Default value:_ `true`.
@@ -531,7 +531,7 @@ See [](#chap-pkgs-fetchers-caveats) for more details on how to work with the `ha
 
 ## `fetchzip` {#sec-pkgs-fetchers-fetchzip}
 
-Returns a [fixed-output derivation](https://nixos.org/manual/nix/stable/glossary.html#gloss-fixed-output-derivation) which downloads an archive from a given URL and decompresses it.
+Returns a [fixed-output derivation](https://nix.dev/manual/nix/stable/glossary.html#gloss-fixed-output-derivation) which downloads an archive from a given URL and decompresses it.
 
 Despite its name, `fetchzip` is not limited to `.zip` files but can also be used with [various compressed tarball formats](#tar-files) by default.
 This can extended by specifying additional attributes, see [](#ex-fetchers-fetchzip-rar-archive) to understand how to do that.
diff --git a/doc/build-helpers/images/binarycache.section.md b/doc/build-helpers/images/binarycache.section.md
index 348b8c49a2a2..f1ac8d525564 100644
--- a/doc/build-helpers/images/binarycache.section.md
+++ b/doc/build-helpers/images/binarycache.section.md
@@ -3,7 +3,7 @@
 `pkgs.mkBinaryCache` is a function for creating Nix flat-file binary caches.
 Such a cache exists as a directory on disk, and can be used as a Nix substituter by passing `--substituter file:///path/to/cache` to Nix commands.
 
-Nix packages are most commonly shared between machines using [HTTP, SSH, or S3](https://nixos.org/manual/nix/stable/package-management/sharing-packages.html), but a flat-file binary cache can still be useful in some situations.
+Nix packages are most commonly shared between machines using [HTTP, SSH, or S3](https://nix.dev/manual/nix/stable/package-management/sharing-packages.html), but a flat-file binary cache can still be useful in some situations.
 For example, you can copy it directly to another machine, or make it available on a network file system.
 It can also be a convenient way to make some Nix packages available inside a container via bind-mounting.
 
@@ -21,7 +21,7 @@ The transitive closure of these derivations' outputs will be copied into the cac
 
 ::: {.note}
 This function is meant for advanced use cases.
-The more idiomatic way to work with flat-file binary caches is via the [nix-copy-closure](https://nixos.org/manual/nix/stable/command-ref/nix-copy-closure.html) command.
+The more idiomatic way to work with flat-file binary caches is via the [nix-copy-closure](https://nix.dev/manual/nix/stable/command-ref/nix-copy-closure.html) command.
 You may also want to consider [dockerTools](#sec-pkgs-dockerTools) for your containerization needs.
 :::
 
diff --git a/doc/build-helpers/images/dockertools.section.md b/doc/build-helpers/images/dockertools.section.md
index f0d240098c41..c17d171e3160 100644
--- a/doc/build-helpers/images/dockertools.section.md
+++ b/doc/build-helpers/images/dockertools.section.md
@@ -104,7 +104,7 @@ Similarly, if you encounter errors similar to `Error_Protocol ("certificate has
   See [](#ex-dockerTools-buildImage-runAsRoot) for how to work with this attribute.
 
   :::{.caution}
-  Using this attribute requires the `kvm` device to be available, see [`system-features`](https://nixos.org/manual/nix/stable/command-ref/conf-file.html#conf-system-features).
+  Using this attribute requires the `kvm` device to be available, see [`system-features`](https://nix.dev/manual/nix/stable/command-ref/conf-file.html#conf-system-features).
   If the `kvm` device isn't available, you should consider using [`buildLayeredImage`](#ssec-pkgs-dockerTools-buildLayeredImage) or [`streamLayeredImage`](#ssec-pkgs-dockerTools-streamLayeredImage) instead.
   Those functions allow scripts to be run as root without access to the `kvm` device.
   :::
@@ -460,7 +460,7 @@ This means that `streamLayeredImage` does not output an image into the Nix store
 You can load the result of this function in Docker with `docker image load`.
 See [](#ex-dockerTools-streamLayeredImage-hello) to see how to do that.
 
-For this function, you specify a [store path](https://nixos.org/manual/nix/stable/store/store-path) or a list of store paths to be added to the image, and the functions will automatically include any dependencies of those paths in the image.
+For this function, you specify a [store path](https://nix.dev/manual/nix/stable/store/store-path) or a list of store paths to be added to the image, and the functions will automatically include any dependencies of those paths in the image.
 The function will attempt to create one layer per object in the Nix store that needs to be added to the image.
 In case there are more objects to include than available layers, the function will put the most ["popular"](https://github.com/NixOS/nixpkgs/tree/release-23.11/pkgs/build-support/references-by-popularity) objects in their own layers, and group all remaining objects into a single layer.
 
@@ -841,7 +841,7 @@ See [](#ex-dockerTools-pullImage-nixprefetchdocker) for a tool that can help gat
 `sha256` (String)
 
 : The hash of the image after it is downloaded.
-  Internally, this is passed to the [`outputHash`](https://nixos.org/manual/nix/stable/language/advanced-attributes#adv-attr-outputHash) attribute of the resulting derivation.
+  Internally, this is passed to the [`outputHash`](https://nix.dev/manual/nix/stable/language/advanced-attributes#adv-attr-outputHash) attribute of the resulting derivation.
   This is needed to provide a guarantee to Nix that the contents of the image haven't changed, because Nix doesn't support the value in `imageDigest`.
 
 `finalImageName` (String; _optional_)
@@ -971,7 +971,7 @@ See [](#ex-dockerTools-exportImage-importingDocker) to understand how to do that
 
 :::{.caution}
 `exportImage` works by unpacking the given image inside a VM.
-Because of this, using this function requires the `kvm` device to be available, see [`system-features`](https://nixos.org/manual/nix/stable/command-ref/conf-file.html#conf-system-features).
+Because of this, using this function requires the `kvm` device to be available, see [`system-features`](https://nix.dev/manual/nix/stable/command-ref/conf-file.html#conf-system-features).
 :::
 
 ### Inputs {#ssec-pkgs-dockerTools-exportImage-inputs}
@@ -1488,7 +1488,7 @@ The environment in the image doesn't match `nix-shell` or `nix-build` exactly, a
 
 : The path to the `bash` binary to use as the shell.
   This shell is started when running the image.
-  This can be seen as an equivalent of the `NIX_BUILD_SHELL` [environment variable](https://nixos.org/manual/nix/stable/command-ref/nix-shell.html#environment-variables) for {manpage}`nix-shell(1)`.
+  This can be seen as an equivalent of the `NIX_BUILD_SHELL` [environment variable](https://nix.dev/manual/nix/stable/command-ref/nix-shell.html#environment-variables) for {manpage}`nix-shell(1)`.
 
   _Default value:_ the `bash` binary from the `bashInteractive` package.
 
diff --git a/doc/build-helpers/testers.chapter.md b/doc/build-helpers/testers.chapter.md
index 193834b1774c..da43f1bbc0ac 100644
--- a/doc/build-helpers/testers.chapter.md
+++ b/doc/build-helpers/testers.chapter.md
@@ -85,7 +85,7 @@ It has two modes:
 
 - Build the returned derivation; its build process will check that internal hyperlinks are correct. This runs in the sandbox, so it will not check external hyperlinks, but it is quick and reliable.
 
-- Invoke the `.online` attribute with [`nix run`](https://nixos.org/manual/nix/stable/command-ref/new-cli/nix3-run) ([experimental](https://nixos.org/manual/nix/stable/contributing/experimental-features#xp-feature-nix-command)). This runs outside the sandbox, and checks that both internal and external hyperlinks are correct.
+- Invoke the `.online` attribute with [`nix run`](https://nix.dev/manual/nix/stable/command-ref/new-cli/nix3-run) ([experimental](https://nix.dev/manual/nix/stable/contributing/experimental-features#xp-feature-nix-command)). This runs outside the sandbox, and checks that both internal and external hyperlinks are correct.
   Example:
 
   ```shell
diff --git a/doc/build-helpers/trivial-build-helpers.chapter.md b/doc/build-helpers/trivial-build-helpers.chapter.md
index 25c49a79ee6b..39ea995a2533 100644
--- a/doc/build-helpers/trivial-build-helpers.chapter.md
+++ b/doc/build-helpers/trivial-build-helpers.chapter.md
@@ -163,10 +163,10 @@ Nixpkgs provides the following functions for producing derivations which write t
 They are useful for creating files from Nix expression, and are all implemented as convenience wrappers around `writeTextFile`.
 
 Each of these functions will cause a derivation to be produced.
-When you coerce the result of each of these functions to a string with [string interpolation](https://nixos.org/manual/nix/stable/language/string-interpolation) or [`toString`](https://nixos.org/manual/nix/stable/language/builtins#builtins-toString), it will evaluate to the [store path](https://nixos.org/manual/nix/stable/store/store-path) of this derivation.
+When you coerce the result of each of these functions to a string with [string interpolation](https://nix.dev/manual/nix/stable/language/string-interpolation) or [`toString`](https://nix.dev/manual/nix/stable/language/builtins#builtins-toString), it will evaluate to the [store path](https://nix.dev/manual/nix/stable/store/store-path) of this derivation.
 
 :::: {.note}
-Some of these functions will put the resulting files within a directory inside the [derivation output](https://nixos.org/manual/nix/stable/language/derivations#attr-outputs).
+Some of these functions will put the resulting files within a directory inside the [derivation output](https://nix.dev/manual/nix/stable/language/derivations#attr-outputs).
 If you need to refer to the resulting files somewhere else in a Nix expression, append their path to the derivation's store path.
 
 For example, if the file destination is a directory:
@@ -344,7 +344,7 @@ Write a text file to the Nix store.
 `allowSubstitutes` (Bool, _optional_)
 
 : Whether to allow substituting from a binary cache.
-  Passed through to [`allowSubstitutes`](https://nixos.org/manual/nix/stable/language/advanced-attributes#adv-attr-allowSubstitutes) of the underlying call to `derivation`.
+  Passed through to [`allowSubstitutes`](https://nix.dev/manual/nix/stable/language/advanced-attributes#adv-attr-allowSubstitutes) of the underlying call to `derivation`.
 
   It defaults to `false`, as running the derivation's simple `builder` executable locally is assumed to be faster than network operations.
   Set it to true if the `checkPhase` step is expensive.
@@ -353,9 +353,9 @@ Write a text file to the Nix store.
 
 `preferLocalBuild` (Bool, _optional_)
 
-: Whether to prefer building locally, even if faster [remote build machines](https://nixos.org/manual/nix/stable/command-ref/conf-file#conf-substituters) are available.
+: Whether to prefer building locally, even if faster [remote build machines](https://nix.dev/manual/nix/stable/command-ref/conf-file#conf-substituters) are available.
 
-  Passed through to [`preferLocalBuild`](https://nixos.org/manual/nix/stable/language/advanced-attributes#adv-attr-preferLocalBuild) of the underlying call to `derivation`.
+  Passed through to [`preferLocalBuild`](https://nix.dev/manual/nix/stable/language/advanced-attributes#adv-attr-preferLocalBuild) of the underlying call to `derivation`.
 
   It defaults to `true` for the same reason `allowSubstitutes` defaults to `false`.
 
@@ -784,7 +784,7 @@ This creates a derivation with a directory structure like the following:
 
 ## `writeClosure` {#trivial-builder-writeClosure}
 
-Given a list of [store paths](https://nixos.org/manual/nix/stable/glossary#gloss-store-path) (or string-like expressions coercible to store paths), write their collective [closure](https://nixos.org/manual/nix/stable/glossary#gloss-closure) to a text file.
+Given a list of [store paths](https://nix.dev/manual/nix/stable/glossary#gloss-store-path) (or string-like expressions coercible to store paths), write their collective [closure](https://nix.dev/manual/nix/stable/glossary#gloss-closure) to a text file.
 
 The result is equivalent to the output of `nix-store -q --requisites`.
 
diff --git a/doc/interoperability/cyclonedx.md b/doc/interoperability/cyclonedx.md
index 2614aa623fac..cd35bcda0fdd 100644
--- a/doc/interoperability/cyclonedx.md
+++ b/doc/interoperability/cyclonedx.md
@@ -17,8 +17,8 @@ Names and values are case-sensitive.
 
 | Namespace     | Description |
 |---------------|-------------|
-| [`nix:narinfo`](#sec-interop.cylonedx-narinfo) | Namespace for properties that are specific to how a component is stored as a [Nix archive](https://nixos.org/manual/nix/stable/glossary#gloss-nar) (NAR) in a [binary cache](https://nixos.org/manual/nix/stable/glossary#gloss-binary-cache). |
-| [`nix:fod`](#sec-interop.cylonedx-fod) | Namespace for properties that describe a [fixed-output derivation](https://nixos.org/manual/nix/stable/glossary#gloss-fixed-output-derivation). |
+| [`nix:narinfo`](#sec-interop.cylonedx-narinfo) | Namespace for properties that are specific to how a component is stored as a [Nix archive](https://nix.dev/manual/nix/stable/glossary#gloss-nar) (NAR) in a [binary cache](https://nix.dev/manual/nix/stable/glossary#gloss-binary-cache). |
+| [`nix:fod`](#sec-interop.cylonedx-fod) | Namespace for properties that describe a [fixed-output derivation](https://nix.dev/manual/nix/stable/glossary#gloss-fixed-output-derivation). |
 
 
 ### `nix:narinfo` {#sec-interop.cylonedx-narinfo}
@@ -43,7 +43,7 @@ The `nix:narinfo` properties should be accompanied by a `nix:store_path` propert
 
 ### `nix:fod` {#sec-interop.cylonedx-fod}
 
-FOD properties describe a [fixed-output derivation](https://nixos.org/manual/nix/stable/glossary#gloss-fixed-output-derivation).
+FOD properties describe a [fixed-output derivation](https://nix.dev/manual/nix/stable/glossary#gloss-fixed-output-derivation).
 The `nix:fod:method` property is required and must be accompanied by a `nix:store_path` property within the same property list.
 All other properties in this namespace are method-specific.
 To reproduce the build of a component the `nix:fod:method` value is resolved to an [appropriate function](#chap-pkgs-fetchers) within Nixpkgs whose arguments intersect with the given properties.
diff --git a/doc/languages-frameworks/haskell.section.md b/doc/languages-frameworks/haskell.section.md
index d9246994676d..f3a97a4c5171 100644
--- a/doc/languages-frameworks/haskell.section.md
+++ b/doc/languages-frameworks/haskell.section.md
@@ -1406,4 +1406,4 @@ relevant.
 [profiling]: https://downloads.haskell.org/~ghc/latest/docs/html/users_guide/profiling.html
 [search.nixos.org]: https://search.nixos.org
 [turtle]: https://hackage.haskell.org/package/turtle
-[import-from-derivation]: https://nixos.org/manual/nix/stable/language/import-from-derivation
+[import-from-derivation]: https://nix.dev/manual/nix/stable/language/import-from-derivation
diff --git a/doc/languages-frameworks/index.md b/doc/languages-frameworks/index.md
index 71269aa6c030..5745e9eaf37c 100644
--- a/doc/languages-frameworks/index.md
+++ b/doc/languages-frameworks/index.md
@@ -8,7 +8,7 @@ Each supported language or software ecosystem has its own package set named `<la
 
   For example, search for [`haskellPackages`](https://search.nixos.org/packages?query=haskellPackages) or [`rubyPackages`](https://search.nixos.org/packages?query=rubyPackages).
 
-- Navigate attribute sets with [`nix repl`](https://nixos.org/manual/nix/stable/command-ref/new-cli/nix3-repl).
+- Navigate attribute sets with [`nix repl`](https://nix.dev/manual/nix/stable/command-ref/new-cli/nix3-repl).
 
   This technique is generally useful to inspect Nix language data structures.
 
@@ -26,15 +26,15 @@ Each supported language or software ecosystem has its own package set named `<la
   ```
   :::
 
-- List all derivations on the command line with [`nix-env --query`](https://nixos.org/manual/nix/stable/command-ref/nix-env/query).
+- List all derivations on the command line with [`nix-env --query`](https://nix.dev/manual/nix/stable/command-ref/nix-env/query).
 
-  `nix-env` is the only convenient way to do that, as it will skip attributes that fail [assertions](https://nixos.org/manual/nix/stable/language/constructs#assertions), such as when a package is [marked as broken](#var-meta-broken), rather than failing the entire evaluation.
+  `nix-env` is the only convenient way to do that, as it will skip attributes that fail [assertions](https://nix.dev/manual/nix/stable/language/constructs#assertions), such as when a package is [marked as broken](#var-meta-broken), rather than failing the entire evaluation.
 
   :::{.example #example-list-haskellPackages}
 
   # List all Python packages in Nixpkgs
 
-  The following command lists all [derivations names](https://nixos.org/manual/nix/stable/language/derivations#attr-name) with their attribute path from the latest Nixpkgs rolling release (`nixpkgs-unstable`).
+  The following command lists all [derivations names](https://nix.dev/manual/nix/stable/language/derivations#attr-name) with their attribute path from the latest Nixpkgs rolling release (`nixpkgs-unstable`).
 
   ```shell-session
   $ nix-env -qaP -f '<nixpkgs>' -A pythonPackages -I nixpkgs=channel:nixpkgs-unstable
diff --git a/doc/languages-frameworks/maven.section.md b/doc/languages-frameworks/maven.section.md
index 095eaba4e648..bff548609058 100644
--- a/doc/languages-frameworks/maven.section.md
+++ b/doc/languages-frameworks/maven.section.md
@@ -110,7 +110,7 @@ jd-cli.overrideMavenAttrs (old: rec {
 By default, `buildMavenPackage` does the following:
 
 1. Run `mvn package -Dmaven.repo.local=$out/.m2 ${mvnParameters}` in the
-   `fetchedMavenDeps` [fixed-output derivation](https://nixos.org/manual/nix/stable/glossary.html#gloss-fixed-output-derivation).
+   `fetchedMavenDeps` [fixed-output derivation](https://nix.dev/manual/nix/stable/glossary.html#gloss-fixed-output-derivation).
 2. Run `mvn package -o -nsu "-Dmaven.repo.local=$mvnDeps/.m2"
    ${mvnParameters}` again in the main derivation.
 
diff --git a/doc/languages-frameworks/nim.section.md b/doc/languages-frameworks/nim.section.md
index 465aa9cdf16c..9c81a3e2c6c7 100644
--- a/doc/languages-frameworks/nim.section.md
+++ b/doc/languages-frameworks/nim.section.md
@@ -57,7 +57,7 @@ $ nix run -f . nim_lk ./result | jq --sort-keys > pkgs/by-name/tt/ttop/lock.json
 ## buildNimSbom {#buildNimSbom}
 
 An alternative to `buildNimPackage` is `buildNimSbom` which builds packages from [CycloneDX SBOM](https://cyclonedx.org/) files.
-`buildNimSbom` resolves Nim dependencies to [fixed-output derivations](https://nixos.org/manual/nix/stable/glossary#gloss-fixed-output-derivation) using the [nix:fod namespace](#sec-interop.cylonedx-fod).
+`buildNimSbom` resolves Nim dependencies to [fixed-output derivations](https://nix.dev/manual/nix/stable/glossary#gloss-fixed-output-derivation) using the [nix:fod namespace](#sec-interop.cylonedx-fod).
 
 In the following minimal example only the source code checkout and a `buildInput` are specified.
 The SBOM file provides metadata such as `pname` and `version` as well as the sources to Nim dependencies.
diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
index 61c211c0dfcb..d6cdf417236b 100644
--- a/doc/languages-frameworks/python.section.md
+++ b/doc/languages-frameworks/python.section.md
@@ -761,7 +761,7 @@ We've now seen how to create an ad-hoc temporary shell session, and how to
 create a single script with Python dependencies, but in the course of normal
 development we're usually working in an entire package repository.
 
-As explained [in the `nix-shell` section](https://nixos.org/manual/nix/stable/command-ref/nix-shell) of the Nix manual, `nix-shell` can also load an expression from a `.nix` file.
+As explained [in the `nix-shell` section](https://nix.dev/manual/nix/stable/command-ref/nix-shell) of the Nix manual, `nix-shell` can also load an expression from a `.nix` file.
 Say we want to have Python 3.13, `numpy` and `toolz`, like before,
 in an environment. We can add a `shell.nix` file describing our dependencies:
 
diff --git a/doc/languages-frameworks/ruby.section.md b/doc/languages-frameworks/ruby.section.md
index 62ab8b309635..9a86e73ae959 100644
--- a/doc/languages-frameworks/ruby.section.md
+++ b/doc/languages-frameworks/ruby.section.md
@@ -32,7 +32,7 @@ Again, it's possible to launch the interpreter from the shell. The Ruby interpre
 
 #### Load Ruby environment from `.nix` expression {#load-ruby-environment-from-.nix-expression}
 
-As explained [in the `nix-shell` section](https://nixos.org/manual/nix/stable/command-ref/nix-shell) of the Nix manual, `nix-shell` can also load an expression from a `.nix` file.
+As explained [in the `nix-shell` section](https://nix.dev/manual/nix/stable/command-ref/nix-shell) of the Nix manual, `nix-shell` can also load an expression from a `.nix` file.
 Say we want to have Ruby, `nokogori`, and `pry`. Consider a `shell.nix` file with:
 
 ```nix
diff --git a/doc/languages-frameworks/rust.section.md b/doc/languages-frameworks/rust.section.md
index 66f821ea21a3..ba290d547ba8 100644
--- a/doc/languages-frameworks/rust.section.md
+++ b/doc/languages-frameworks/rust.section.md
@@ -907,7 +907,7 @@ $ cargo test
 ## Using community maintained Rust toolchains {#using-community-maintained-rust-toolchains}
 
 ::: {.note}
-The following projects cannot be used within Nixpkgs, since [Import From Derivation](https://nixos.org/manual/nix/unstable/language/import-from-derivation) (IFD) is disallowed in Nixpkgs.
+The following projects cannot be used within Nixpkgs, since [Import From Derivation](https://nix.dev/manual/nix/unstable/language/import-from-derivation) (IFD) is disallowed in Nixpkgs.
 To package things that require Rust nightly, `RUSTC_BOOTSTRAP = true;` can sometimes be used as a hack.
 :::
 
diff --git a/doc/manpage-urls.json b/doc/manpage-urls.json
index 4533ec2743f7..ae89fcb6dccf 100644
--- a/doc/manpage-urls.json
+++ b/doc/manpage-urls.json
@@ -68,8 +68,8 @@
   "networkctl(1)": "https://www.freedesktop.org/software/systemd/man/networkctl.html",
   "networkd.conf(5)": "https://www.freedesktop.org/software/systemd/man/networkd.conf.html",
   "networkd.conf.d(5)": "https://www.freedesktop.org/software/systemd/man/networkd.conf.d.html",
-  "nix-shell(1)": "https://nixos.org/manual/nix/stable/command-ref/nix-shell.html",
-  "nix.conf(5)": "https://nixos.org/manual/nix/stable/command-ref/conf-file.html",
+  "nix-shell(1)": "https://nix.dev/manual/nix/stable/command-ref/nix-shell.html",
+  "nix.conf(5)": "https://nix.dev/manual/nix/stable/command-ref/conf-file.html",
   "nss-myhostname(8)": "https://www.freedesktop.org/software/systemd/man/nss-myhostname.html",
   "nss-mymachines(8)": "https://www.freedesktop.org/software/systemd/man/nss-mymachines.html",
   "nss-resolve(8)": "https://www.freedesktop.org/software/systemd/man/nss-resolve.html",
diff --git a/doc/module-system/module-system.chapter.md b/doc/module-system/module-system.chapter.md
index 703d832c7931..f4a9f2750b3b 100644
--- a/doc/module-system/module-system.chapter.md
+++ b/doc/module-system/module-system.chapter.md
@@ -46,7 +46,7 @@ If the `class` attribute is set and non-`null`, the module system will reject `i
 
 The `class` value should be a string in lower [camel case](https://en.wikipedia.org/wiki/Camel_case).
 
-If applicable, the `class` should match the "prefix" of the attributes used in (experimental) [flakes](https://nixos.org/manual/nix/stable/command-ref/new-cli/nix3-flake.html#description). Some examples are:
+If applicable, the `class` should match the "prefix" of the attributes used in (experimental) [flakes](https://nix.dev/manual/nix/stable/command-ref/new-cli/nix3-flake.html#description). Some examples are:
 
  - `nixos` as in `flake.nixosModules`
  - `nixosTest`: modules that constitute a [NixOS VM test](https://nixos.org/manual/nixos/stable/index.html#sec-nixos-tests)
diff --git a/doc/preface.chapter.md b/doc/preface.chapter.md
index 296872d1552f..3c6d48cd8170 100644
--- a/doc/preface.chapter.md
+++ b/doc/preface.chapter.md
@@ -25,7 +25,7 @@ collection are Nix expressions for
 With these expressions the Nix package manager can build binary packages.
 
 Packages, including the Nix packages collection, are distributed through
-[channels](https://nixos.org/nix/manual/#sec-channels). The collection is
+[channels](https://nix.dev/manual/nix/stable/#sec-channels). The collection is
 distributed for users of Nix on non-NixOS distributions through the channel
 `nixpkgs-unstable`. Users of NixOS generally use one of the `nixos-*` channels,
 e.g. `nixos-22.11`, which includes all packages and modules for the stable NixOS
diff --git a/doc/stdenv/meta.chapter.md b/doc/stdenv/meta.chapter.md
index 947009869ff1..47640940e6e3 100644
--- a/doc/stdenv/meta.chapter.md
+++ b/doc/stdenv/meta.chapter.md
@@ -101,7 +101,7 @@ The name of the main binary for the package. This affects the binary `nix run` e
 
 ### `priority` {#var-meta-priority}
 
-The *priority* of the package, used by `nix-env` to resolve file name conflicts between packages. See the [manual page for `nix-env`](https://nixos.org/manual/nix/stable/command-ref/nix-env) for details. Example: `"10"` (a low-priority package).
+The *priority* of the package, used by `nix-env` to resolve file name conflicts between packages. See the [manual page for `nix-env`](https://nix.dev/manual/nix/stable/command-ref/nix-env) for details. Example: `"10"` (a low-priority package).
 
 ### `platforms` {#var-meta-platforms}
 
diff --git a/doc/stdenv/passthru.chapter.md b/doc/stdenv/passthru.chapter.md
index f10e61908d7a..8e9ef1822973 100644
--- a/doc/stdenv/passthru.chapter.md
+++ b/doc/stdenv/passthru.chapter.md
@@ -1,7 +1,7 @@
 # Passthru-attributes {#chap-passthru}
 []{#var-stdenv-passthru} []{#special-variables} <!-- legacy anchors -->
 
-As opposed to most other `mkDerivation` input attributes, `passthru` is not passed to the derivation's [`builder` executable](https://nixos.org/manual/nix/stable/expressions/derivations.html#attr-builder).
+As opposed to most other `mkDerivation` input attributes, `passthru` is not passed to the derivation's [`builder` executable](https://nix.dev/manual/nix/stable/expressions/derivations.html#attr-builder).
 Changing it will not trigger a rebuild – it is "passed through".
 Its value can be accessed as if it was set inside a derivation.
 
diff --git a/doc/stdenv/stdenv.chapter.md b/doc/stdenv/stdenv.chapter.md
index 24536c35b2c3..fd90e16909bb 100644
--- a/doc/stdenv/stdenv.chapter.md
+++ b/doc/stdenv/stdenv.chapter.md
@@ -108,7 +108,7 @@ genericBuild
 
 ### Building a `stdenv` package in `nix-shell` {#sec-building-stdenv-package-in-nix-shell}
 
-To build a `stdenv` package in a [`nix-shell`](https://nixos.org/manual/nix/unstable/command-ref/nix-shell.html), enter a shell, find the [phases](#sec-stdenv-phases) you wish to build, then invoke `genericBuild` manually:
+To build a `stdenv` package in a [`nix-shell`](https://nix.dev/manual/nix/unstable/command-ref/nix-shell.html), enter a shell, find the [phases](#sec-stdenv-phases) you wish to build, then invoke `genericBuild` manually:
 
 Go to an empty directory, invoke `nix-shell` with the desired package, and from inside the shell, set the output variables to a writable directory:
 
@@ -158,7 +158,7 @@ type buildPhase
 then change it in a text editor, and paste it back to the terminal.
 
 ::: {.note}
-This method may have some inconsistencies in environment variables and behaviour compared to a normal build within the [Nix build sandbox](https://nixos.org/manual/nix/unstable/language/derivations#builder-execution).
+This method may have some inconsistencies in environment variables and behaviour compared to a normal build within the [Nix build sandbox](https://nix.dev/manual/nix/unstable/language/derivations#builder-execution).
 The following is a non-exhaustive list of such differences:
 
 - `TMP`, `TMPDIR`, and similar variables likely point to non-empty directories that the build might conflict with files in.
@@ -166,7 +166,7 @@ The following is a non-exhaustive list of such differences:
 - Other environment variables may be inconsistent with a `nix-build` either due to `nix-shell`'s initialization script or due to the use of `nix-shell` without the `--pure` option.
 
 If the build fails differently inside the shell than in the sandbox, consider using [`breakpointHook`](#breakpointhook) and invoking `nix-build` instead.
-The [`--keep-failed`](https://nixos.org/manual/nix/unstable/command-ref/conf-file#conf-keep-failed) option for `nix-build` may also be useful to examine the build directory of a failed build.
+The [`--keep-failed`](https://nix.dev/manual/nix/unstable/command-ref/conf-file#conf-keep-failed) option for `nix-build` may also be useful to examine the build directory of a failed build.
 :::
 
 ## Tools provided by `stdenv` {#sec-tools-of-stdenv}
@@ -558,7 +558,7 @@ See also the section about [`passthru.tests`](#var-passthru-tests).
 
 ## Phases {#sec-stdenv-phases}
 
-`stdenv.mkDerivation` sets the Nix [derivation](https://nixos.org/manual/nix/stable/expressions/derivations.html#derivations)'s builder to a script that loads the stdenv `setup.sh` bash library and calls `genericBuild`. Most packaging functions rely on this default builder.
+`stdenv.mkDerivation` sets the Nix [derivation](https://nix.dev/manual/nix/stable/expressions/derivations.html#derivations)'s builder to a script that loads the stdenv `setup.sh` bash library and calls `genericBuild`. Most packaging functions rely on this default builder.
 
 This generic command either invokes a script at *buildCommandPath*, or a *buildCommand*, or a number of *phases*. Package builds are split into phases to make it easier to override specific parts of the build (e.g., unpacking the sources or installing the binaries).
 
diff --git a/doc/using/overlays.chapter.md b/doc/using/overlays.chapter.md
index c9b631500e78..681ea0d96e1b 100644
--- a/doc/using/overlays.chapter.md
+++ b/doc/using/overlays.chapter.md
@@ -24,7 +24,7 @@ The list of overlays is determined as follows.
 
 2.  Otherwise, if the Nix path entry `<nixpkgs-overlays>` exists, we look for overlays at that path, as described below.
 
-    See the [section on `NIX_PATH`](https://nixos.org/manual/nix/stable/command-ref/env-common.html#env-NIX_PATH) in the Nix manual for more details on how to set a value for `<nixpkgs-overlays>.`
+    See the [section on `NIX_PATH`](https://nix.dev/manual/nix/stable/command-ref/env-common.html#env-NIX_PATH) in the Nix manual for more details on how to set a value for `<nixpkgs-overlays>.`
 
 3.  If one of `~/.config/nixpkgs/overlays.nix` and `~/.config/nixpkgs/overlays/` exists, then we look for overlays at that path, as described below. It is an error if both exist.
 
diff --git a/lib/attrsets.nix b/lib/attrsets.nix
index 564625050b6a..99ee4843c1c6 100644
--- a/lib/attrsets.nix
+++ b/lib/attrsets.nix
@@ -41,7 +41,7 @@ rec {
   /**
     Returns an attribute from nested attribute sets.
 
-    Nix has an [attribute selection operator `.`](https://nixos.org/manual/nix/stable/language/operators#attribute-selection) which is sufficient for such queries, as long as the number of attributes is static. For example:
+    Nix has an [attribute selection operator `.`](https://nix.dev/manual/nix/stable/language/operators#attribute-selection) which is sufficient for such queries, as long as the number of attributes is static. For example:
 
     ```nix
     (x.a.b or 6) == attrByPath ["a" "b"] 6 x
@@ -108,7 +108,7 @@ rec {
   /**
     Returns if an attribute from nested attribute set exists.
 
-    Nix has a [has attribute operator `?`](https://nixos.org/manual/nix/stable/language/operators#has-attribute), which is sufficient for such queries, as long as the number of attributes is static. For example:
+    Nix has a [has attribute operator `?`](https://nix.dev/manual/nix/stable/language/operators#has-attribute), which is sufficient for such queries, as long as the number of attributes is static. For example:
 
     ```nix
     (x?a.b) == hasAttrByPath ["a" "b"] x
@@ -294,7 +294,7 @@ rec {
     Like `attrByPath`, but without a default value. If it doesn't find the
     path it will throw an error.
 
-    Nix has an [attribute selection operator](https://nixos.org/manual/nix/stable/language/operators#attribute-selection) which is sufficient for such queries, as long as the number of attributes is static. For example:
+    Nix has an [attribute selection operator](https://nix.dev/manual/nix/stable/language/operators#attribute-selection) which is sufficient for such queries, as long as the number of attributes is static. For example:
 
     ```nix
     x.a.b == getAttrFromPath ["a" "b"] x
@@ -1085,7 +1085,7 @@ rec {
   mapAttrsToList = f: attrs: attrValues (mapAttrs f attrs);
 
   /**
-    Deconstruct an attrset to a list of name-value pairs as expected by [`builtins.listToAttrs`](https://nixos.org/manual/nix/stable/language/builtins.html#builtins-listToAttrs).
+    Deconstruct an attrset to a list of name-value pairs as expected by [`builtins.listToAttrs`](https://nix.dev/manual/nix/stable/language/builtins.html#builtins-listToAttrs).
     Each element of the resulting list is an attribute set with these attributes:
     - `name` (string): The name of the attribute
     - `value` (any): The value of the attribute
diff --git a/lib/customisation.nix b/lib/customisation.nix
index 39b59d7cdf6f..2a14d7526c09 100644
--- a/lib/customisation.nix
+++ b/lib/customisation.nix
@@ -821,7 +821,7 @@ rec {
     to ensure that the overriding functionality of the result derivation
     work as expected.
     Modifications that breaks the overriding include
-    direct [attribute set update](https://nixos.org/manual/nix/stable/language/operators#update)
+    direct [attribute set update](https://nix.dev/manual/nix/stable/language/operators#update)
     and [`lib.extendDerivation`](#function-library-lib.customisation.extendDerivation).
     :::
   */
diff --git a/lib/fileset/README.md b/lib/fileset/README.md
index 80e7146992a8..2349fc5fd29e 100644
--- a/lib/fileset/README.md
+++ b/lib/fileset/README.md
@@ -206,7 +206,7 @@ File sets do not support Nix store paths in strings such as `"/nix/store/...-sou
 
 Arguments:
 - (+) Such paths are usually produced by derivations, which means `toSource` would either:
-  - Require [Import From Derivation](https://nixos.org/manual/nix/unstable/language/import-from-derivation) (IFD) if `builtins.path` is used as the underlying primitive
+  - Require [Import From Derivation](https://nix.dev/manual/nix/unstable/language/import-from-derivation) (IFD) if `builtins.path` is used as the underlying primitive
   - Require importing the entire `root` into the store such that derivations can be used to do the filtering
 - (+) The convenient path coercion like `union ./foo ./bar` wouldn't work for absolute paths, requiring more verbose alternate interfaces:
   - `let root = "/nix/store/...-source"; in union "${root}/foo" "${root}/bar"`
diff --git a/lib/fileset/default.nix b/lib/fileset/default.nix
index 3c51c6d4dab4..2bd61fdac16d 100644
--- a/lib/fileset/default.nix
+++ b/lib/fileset/default.nix
@@ -59,7 +59,7 @@
 
   # Implicit coercion from paths to file sets {#sec-fileset-path-coercion}
 
-  All functions accepting file sets as arguments can also accept [paths](https://nixos.org/manual/nix/stable/language/values.html#type-path) as arguments.
+  All functions accepting file sets as arguments can also accept [paths](https://nix.dev/manual/nix/stable/language/values.html#type-path) as arguments.
   Such path arguments are implicitly coerced to file sets containing all files under that path:
   - A path to a file turns into a file set containing that single file.
   - A path to a directory turns into a file set containing all files _recursively_ in that directory.
@@ -74,7 +74,7 @@
   :::{.note}
   File set coercion does _not_ add any of the files under the coerced paths to the store.
   Only the [`toSource`](#function-library-lib.fileset.toSource) function adds files to the Nix store, and only those files contained in the `fileset` argument.
-  This is in contrast to using [paths in string interpolation](https://nixos.org/manual/nix/stable/language/values.html#type-path), which does add the entire referenced path to the store.
+  This is in contrast to using [paths in string interpolation](https://nix.dev/manual/nix/stable/language/values.html#type-path), which does add the entire referenced path to the store.
   :::
 
   ## Example {#sec-fileset-path-coercion-example}
@@ -314,7 +314,7 @@ in
       actualFileset;
 
   /**
-    Add the local files contained in `fileset` to the store as a single [store path](https://nixos.org/manual/nix/stable/glossary#gloss-store-path) rooted at `root`.
+    Add the local files contained in `fileset` to the store as a single [store path](https://nix.dev/manual/nix/stable/glossary#gloss-store-path) rooted at `root`.
 
     The result is the store path as a string-like value, making it usable e.g. as the `src` of a derivation, or in string interpolation:
     ```nix
@@ -332,8 +332,8 @@ in
 
     `root` (Path; _required_)
 
-    : The local directory [path](https://nixos.org/manual/nix/stable/language/values.html#type-path) that will correspond to the root of the resulting store path.
-      Paths in [strings](https://nixos.org/manual/nix/stable/language/values.html#type-string), including Nix store paths, cannot be passed as `root`.
+    : The local directory [path](https://nix.dev/manual/nix/stable/language/values.html#type-path) that will correspond to the root of the resulting store path.
+      Paths in [strings](https://nix.dev/manual/nix/stable/language/values.html#type-string), including Nix store paths, cannot be passed as `root`.
       `root` has to be a directory.
 
       :::{.note}
@@ -756,7 +756,7 @@ in
       - `name` (String): The name of the file
 
       - `type` (String, one of `"regular"`, `"symlink"` or `"unknown"`): The type of the file.
-        This matches result of calling [`builtins.readFileType`](https://nixos.org/manual/nix/stable/language/builtins.html#builtins-readFileType) on the file's path.
+        This matches result of calling [`builtins.readFileType`](https://nix.dev/manual/nix/stable/language/builtins.html#builtins-readFileType) on the file's path.
 
       - `hasExt` (String -> Bool): Whether the file has a certain file extension.
         `hasExt ext` is true only if `hasSuffix ".${ext}" name`.
@@ -913,7 +913,7 @@ in
 
     `path`
 
-    : The [path](https://nixos.org/manual/nix/stable/language/values#type-path) to the working directory of a local Git repository.
+    : The [path](https://nix.dev/manual/nix/stable/language/values#type-path) to the working directory of a local Git repository.
       This directory must contain a `.git` file or subdirectory.
 
     # Type
@@ -944,7 +944,7 @@ in
     The first argument allows configuration with an attribute set,
     while the second argument is the path to the Git working tree.
 
-    `gitTrackedWith` does not perform any filtering when the path is a [Nix store path](https://nixos.org/manual/nix/stable/store/store-path.html#store-path) and not a repository.
+    `gitTrackedWith` does not perform any filtering when the path is a [Nix store path](https://nix.dev/manual/nix/stable/store/store-path.html#store-path) and not a repository.
     In this way, it accommodates the use case where the expression that makes the `gitTracked` call does not reside in an actual git repository anymore,
     and has presumably already been fetched in a way that excludes untracked files.
     Fetchers with such equivalent behavior include `builtins.fetchGit`, `builtins.fetchTree` (experimental), and `pkgs.fetchgit` when used without `leaveDotGit`.
@@ -956,7 +956,7 @@ in
     (which uses [`--cached`](https://git-scm.com/docs/git-ls-files#Documentation/git-ls-files.txt--c) by default).
 
     :::{.warning}
-    Currently this function is based on [`builtins.fetchGit`](https://nixos.org/manual/nix/stable/language/builtins.html#builtins-fetchGit)
+    Currently this function is based on [`builtins.fetchGit`](https://nix.dev/manual/nix/stable/language/builtins.html#builtins-fetchGit)
     As such, this function causes all Git-tracked files to be unnecessarily added to the Nix store,
     without being re-usable by [`toSource`](#function-library-lib.fileset.toSource).
 
@@ -971,7 +971,7 @@ in
         If `true`, this is equivalent to passing the [--recurse-submodules](https://git-scm.com/docs/git-ls-files#Documentation/git-ls-files.txt---recurse-submodules) flag to `git ls-files`.
 
       `path`
-      : The [path](https://nixos.org/manual/nix/stable/language/values#type-path) to the working directory of a local Git repository.
+      : The [path](https://nix.dev/manual/nix/stable/language/values#type-path) to the working directory of a local Git repository.
         This directory must contain a `.git` file or subdirectory.
 
     # Type
diff --git a/lib/fixed-points.nix b/lib/fixed-points.nix
index f4e06473e5ea..20aac488b9f4 100644
--- a/lib/fixed-points.nix
+++ b/lib/fixed-points.nix
@@ -12,7 +12,7 @@ rec {
 
     This section explains `fix` by refactoring from syntactic recursion to a call of `fix` instead.
 
-    For context, Nix lets you define attributes in terms of other attributes syntactically using the [`rec { }` syntax](https://nixos.org/manual/nix/stable/language/constructs.html#recursive-sets).
+    For context, Nix lets you define attributes in terms of other attributes syntactically using the [`rec { }` syntax](https://nix.dev/manual/nix/stable/language/constructs.html#recursive-sets).
 
     ```nix
     nix-repl> rec {
diff --git a/lib/lists.nix b/lib/lists.nix
index a59613f06ef3..e1be318812cb 100644
--- a/lib/lists.nix
+++ b/lib/lists.nix
@@ -204,7 +204,7 @@ rec {
     Before each application of the operator, the accumulator value is evaluated.
     This behavior makes this function stricter than [`foldl`](#function-library-lib.lists.foldl).
 
-    Unlike [`builtins.foldl'`](https://nixos.org/manual/nix/unstable/language/builtins.html#builtins-foldl'),
+    Unlike [`builtins.foldl'`](https://nix.dev/manual/nix/unstable/language/builtins.html#builtins-foldl'),
     the initial accumulator argument is evaluated before the first iteration.
 
     A call like
@@ -351,7 +351,7 @@ rec {
     This function is strict in the result of the predicate function for each element.
     This function has O(n) complexity.
 
-    Also see [`builtins.filter`](https://nixos.org/manual/nix/stable/language/builtins.html#builtins-filter) (available as `lib.lists.filter`),
+    Also see [`builtins.filter`](https://nix.dev/manual/nix/stable/language/builtins.html#builtins-filter) (available as `lib.lists.filter`),
     which can be used instead when the index isn't needed.
 
     # Inputs
diff --git a/lib/meta.nix b/lib/meta.nix
index d60cb9287e3e..dc3fe25a705f 100644
--- a/lib/meta.nix
+++ b/lib/meta.nix
@@ -70,7 +70,7 @@ rec {
   dontDistribute = drv: addMetaAttrs { hydraPlatforms = [ ]; } drv;
 
   /**
-    Change the [symbolic name of a derivation](https://nixos.org/manual/nix/stable/language/derivations.html#attr-name).
+    Change the [symbolic name of a derivation](https://nix.dev/manual/nix/stable/language/derivations.html#attr-name).
 
     :::{.warning}
     Dependent derivations will be rebuilt when the symbolic name is changed.
diff --git a/lib/path/README.md b/lib/path/README.md
index 2ebe85637e22..649ff7b36362 100644
--- a/lib/path/README.md
+++ b/lib/path/README.md
@@ -7,7 +7,7 @@ It does not read files from the filesystem.
 It exists to support the native Nix [path value type] with extra functionality.
 
 [filesystem paths]: https://en.m.wikipedia.org/wiki/Path_(computing)
-[path value type]: https://nixos.org/manual/nix/stable/language/values.html#type-path
+[path value type]: https://nix.dev/manual/nix/stable/language/values.html#type-path
 
 As an extension of the path value type, it inherits the same intended use cases and limitations:
 - Only use paths to access files at evaluation time, such as the local project source.
@@ -25,7 +25,7 @@ Overall, this library works with two types of paths:
   A subpath refers to a specific file or directory within an absolute base directory.
   It is a stricter form of a relative path, notably [without support for `..` components][parents] since those could escape the base directory.
 
-[string value type]: https://nixos.org/manual/nix/stable/language/values.html#type-string
+[string value type]: https://nix.dev/manual/nix/stable/language/values.html#type-string
 
 This library is designed to be as safe and intuitive as possible, throwing errors when operations are attempted that would produce surprising results, and giving the expected result otherwise.
 
diff --git a/lib/path/default.nix b/lib/path/default.nix
index 6736e7ab5beb..908250c1d83c 100644
--- a/lib/path/default.nix
+++ b/lib/path/default.nix
@@ -146,7 +146,7 @@ let
   # Type: [ String ] -> Bool
   #
   # Whether path components have a store path as a prefix, according to
-  # https://nixos.org/manual/nix/stable/store/store-path.html#store-path.
+  # https://nix.dev/manual/nix/stable/store/store-path.html#store-path.
   componentsHaveStorePathPrefix =
     components:
     # path starts with the store directory (typically /nix/store)
@@ -175,7 +175,7 @@ in
     Append a subpath string to a path.
 
     Like `path + ("/" + string)` but safer, because it errors instead of returning potentially surprising results.
-    More specifically, it checks that the first argument is a [path value type](https://nixos.org/manual/nix/stable/language/values.html#type-path"),
+    More specifically, it checks that the first argument is a [path value type](https://nix.dev/manual/nix/stable/language/values.html#type-path"),
     and that the second argument is a [valid subpath string](#function-library-lib.path.subpath.isValid).
 
     Laws:
@@ -369,7 +369,7 @@ in
     joinRelPath components;
 
   /**
-    Split the filesystem root from a [path](https://nixos.org/manual/nix/stable/language/values.html#type-path).
+    Split the filesystem root from a [path](https://nix.dev/manual/nix/stable/language/values.html#type-path).
     The result is an attribute set with these attributes:
     - `root`: The filesystem root of the path, meaning that this directory has no parent directory.
     - `subpath`: The [normalised subpath string](#function-library-lib.path.subpath.normalise) that when [appended](#function-library-lib.path.append) to `root` returns the original path.
@@ -382,7 +382,7 @@ in
               (splitRoot p).root
               (splitRoot p).subpath
 
-    - Trying to get the parent directory of `root` using [`dirOf`](https://nixos.org/manual/nix/stable/language/builtins.html#builtins-dirOf) returns `root` itself:
+    - Trying to get the parent directory of `root` using [`dirOf`](https://nix.dev/manual/nix/stable/language/builtins.html#builtins-dirOf) returns `root` itself:
 
           dirOf (splitRoot p).root == (splitRoot p).root
 
@@ -433,8 +433,8 @@ in
     };
 
   /**
-    Whether a [path](https://nixos.org/manual/nix/stable/language/values.html#type-path)
-    has a [store path](https://nixos.org/manual/nix/stable/store/store-path.html#store-path)
+    Whether a [path](https://nix.dev/manual/nix/stable/language/values.html#type-path)
+    has a [store path](https://nix.dev/manual/nix/stable/store/store-path.html#store-path)
     as a prefix.
 
     :::{.note}
diff --git a/lib/sources.nix b/lib/sources.nix
index 4d67ea30b62c..943ed34609c0 100644
--- a/lib/sources.nix
+++ b/lib/sources.nix
@@ -130,7 +130,7 @@ let
       # The function will be combined with the && operator such
       # that src.filter is called lazily.
       # For implementing a filter, see
-      # https://nixos.org/nix/manual/#builtin-filterSource
+      # https://nix.dev/manual/nix/stable/#builtin-filterSource
       # Type: A function (path -> type -> bool)
       filter ? _path: _type: true,
       # Optional name to use as part of the store path.
diff --git a/nixos/doc/manual/configuration/config-file.section.md b/nixos/doc/manual/configuration/config-file.section.md
index f09e7c0f03f1..c6760eff3a4d 100644
--- a/nixos/doc/manual/configuration/config-file.section.md
+++ b/nixos/doc/manual/configuration/config-file.section.md
@@ -108,7 +108,7 @@ Strings
     (disregarding the indentation of empty lines), and that characters
     like `"` and `\` are not special (making it more convenient for
     including things like shell code). See more info about this in the
-    Nix manual [here](https://nixos.org/nix/manual/#ssec-values).
+    Nix manual [here](https://nix.dev/manual/nix/stable/#ssec-values).
 
 Booleans
 
diff --git a/nixos/doc/manual/configuration/config-syntax.chapter.md b/nixos/doc/manual/configuration/config-syntax.chapter.md
index 9e606b2b82af..5b4fbc2c6f36 100644
--- a/nixos/doc/manual/configuration/config-syntax.chapter.md
+++ b/nixos/doc/manual/configuration/config-syntax.chapter.md
@@ -7,7 +7,7 @@ means you have all the expressive power of that language at your
 disposal, including the ability to abstract over common patterns, which
 is very useful when managing complex systems. The syntax and semantics
 of the Nix language are fully described in the [Nix
-manual](https://nixos.org/nix/manual/#chap-writing-nix-expressions), but
+manual](https://nix.dev/manual/nix/stable/#chap-writing-nix-expressions), but
 here we give a short overview of the most important constructs useful in
 NixOS configuration files.
 
diff --git a/nixos/doc/manual/configuration/customizing-packages.section.md b/nixos/doc/manual/configuration/customizing-packages.section.md
index a462781f6fa6..5da20d6d097a 100644
--- a/nixos/doc/manual/configuration/customizing-packages.section.md
+++ b/nixos/doc/manual/configuration/customizing-packages.section.md
@@ -15,7 +15,7 @@ The Nixpkgs configuration for a NixOS system is set by the {option}`nixpkgs.conf
 
 :::{.note}
 This only allows unfree software in the given NixOS configuration.
-For users invoking Nix commands such as [`nix-build`](https://nixos.org/manual/nix/stable/command-ref/nix-build), Nixpkgs is configured independently.
+For users invoking Nix commands such as [`nix-build`](https://nix.dev/manual/nix/stable/command-ref/nix-build), Nixpkgs is configured independently.
 See the [Nixpkgs manual section on global configuration](https://nixos.org/manual/nixpkgs/unstable/#chap-packageconfig) for details.
 :::
 ::::
diff --git a/nixos/doc/manual/development/assertions.section.md b/nixos/doc/manual/development/assertions.section.md
index ad68398bf830..2296d3a65535 100644
--- a/nixos/doc/manual/development/assertions.section.md
+++ b/nixos/doc/manual/development/assertions.section.md
@@ -2,7 +2,7 @@
 
 When configuration problems are detectable in a module, it is a good idea to write an assertion or warning. Doing so provides clear feedback to the user and prevents errors after the build.
 
-Although Nix has the `abort` and `builtins.trace` [functions](https://nixos.org/nix/manual/#ssec-builtins) to perform such tasks, they are not ideally suited for NixOS modules. Instead of these functions, you can declare your warnings and assertions using the NixOS module system.
+Although Nix has the `abort` and `builtins.trace` [functions](https://nix.dev/manual/nix/stable/#ssec-builtins) to perform such tasks, they are not ideally suited for NixOS modules. Instead of these functions, you can declare your warnings and assertions using the NixOS module system.
 
 ## Warnings {#sec-assertions-warnings}
 
diff --git a/nixos/doc/manual/development/running-nixos-tests.section.md b/nixos/doc/manual/development/running-nixos-tests.section.md
index b8191ebd313c..136f1d22012a 100644
--- a/nixos/doc/manual/development/running-nixos-tests.section.md
+++ b/nixos/doc/manual/development/running-nixos-tests.section.md
@@ -22,9 +22,9 @@ $ nix-store --read-log result
 ## System Requirements {#sec-running-nixos-tests-requirements}
 
 NixOS tests require virtualization support.
-This means that the machine must have `kvm` in its [system features](https://nixos.org/manual/nix/stable/command-ref/conf-file.html?highlight=system-features#conf-system-features) list, or `apple-virt` in case of macOS.
+This means that the machine must have `kvm` in its [system features](https://nix.dev/manual/nix/stable/command-ref/conf-file.html?highlight=system-features#conf-system-features) list, or `apple-virt` in case of macOS.
 These features are autodetected locally, but `apple-virt` is only autodetected since Nix 2.19.0.
 
-Features of **remote builders** must additionally be configured manually on the client, e.g. on NixOS with [`nix.buildMachines.*.supportedFeatures`](https://search.nixos.org/options?show=nix.buildMachines.*.supportedFeatures&sort=alpha_asc&query=nix.buildMachines) or through general [Nix configuration](https://nixos.org/manual/nix/stable/advanced-topics/distributed-builds).
+Features of **remote builders** must additionally be configured manually on the client, e.g. on NixOS with [`nix.buildMachines.*.supportedFeatures`](https://search.nixos.org/options?show=nix.buildMachines.*.supportedFeatures&sort=alpha_asc&query=nix.buildMachines) or through general [Nix configuration](https://nix.dev/manual/nix/stable/advanced-topics/distributed-builds).
 
 If you run the tests on a **macOS** machine, you also need a "remote" builder for Linux; possibly a VM. [nix-darwin](https://daiderd.com/nix-darwin/) users may enable [`nix.linux-builder.enable`](https://daiderd.com/nix-darwin/manual/index.html#opt-nix.linux-builder.enable) to launch such a VM.
diff --git a/nixos/doc/manual/development/writing-modules.chapter.md b/nixos/doc/manual/development/writing-modules.chapter.md
index a58ebb1709ab..d22d5858d431 100644
--- a/nixos/doc/manual/development/writing-modules.chapter.md
+++ b/nixos/doc/manual/development/writing-modules.chapter.md
@@ -62,7 +62,7 @@ The meaning of each part is as follows.
 
 -   The first line makes the current Nix expression a function. The variable
     `pkgs` contains Nixpkgs (by default, it takes the `nixpkgs` entry of
-    `NIX_PATH`, see the [Nix manual](https://nixos.org/manual/nix/stable/#sec-common-env)
+    `NIX_PATH`, see the [Nix manual](https://nix.dev/manual/nix/stable/#sec-common-env)
     for further details), while `config` contains the full system
     configuration. This line can be omitted if there is no reference to
     `pkgs` and `config` inside the module.
diff --git a/nixos/doc/manual/installation/changing-config.chapter.md b/nixos/doc/manual/installation/changing-config.chapter.md
index 6e44794a7062..747f3172d3c6 100644
--- a/nixos/doc/manual/installation/changing-config.chapter.md
+++ b/nixos/doc/manual/installation/changing-config.chapter.md
@@ -61,7 +61,7 @@ A repl, or read-eval-print loop, is also available. You can inspect your configu
 # nixos-rebuild repl
 ```
 
-Your configuration is loaded into the `config` variable. Use tab for autocompletion, use the `:r` command to reload the configuration files. See `:?` or [`nix repl` in the Nix manual](https://nixos.org/manual/nix/stable/command-ref/new-cli/nix3-repl.html) to learn more.
+Your configuration is loaded into the `config` variable. Use tab for autocompletion, use the `:r` command to reload the configuration files. See `:?` or [`nix repl` in the Nix manual](https://nix.dev/manual/nix/stable/command-ref/new-cli/nix3-repl.html) to learn more.
 
 Finally, you can do
 
diff --git a/nixos/doc/manual/installation/installing-from-other-distro.section.md b/nixos/doc/manual/installation/installing-from-other-distro.section.md
index 134192fa425b..5e3b060e15ad 100644
--- a/nixos/doc/manual/installation/installing-from-other-distro.section.md
+++ b/nixos/doc/manual/installation/installing-from-other-distro.section.md
@@ -26,7 +26,7 @@ The first steps to all these are the same:
     ```
 
     More details in the [ Nix
-    manual](https://nixos.org/nix/manual/#chap-quick-start)
+    manual](https://nix.dev/manual/nix/stable/#chap-quick-start)
 
 1.  Switch to the NixOS channel:
 
diff --git a/nixos/doc/manual/preface.md b/nixos/doc/manual/preface.md
index 6ccb9a1ea1c8..d563a9aa29ad 100644
--- a/nixos/doc/manual/preface.md
+++ b/nixos/doc/manual/preface.md
@@ -2,7 +2,7 @@
 
 This manual describes how to install, use and extend NixOS, a Linux distribution based on the purely functional package management system [Nix](https://nixos.org/nix), that is composed using modules and packages defined in the [Nixpkgs](https://nixos.org/nixpkgs) project.
 
-Additional information regarding the Nix package manager and the Nixpkgs project can be found in respectively the [Nix manual](https://nixos.org/nix/manual) and the [Nixpkgs manual](https://nixos.org/manual/nixpkgs/stable).
+Additional information regarding the Nix package manager and the Nixpkgs project can be found in respectively the [Nix manual](https://nix.dev/manual/nix/stable) and the [Nixpkgs manual](https://nixos.org/manual/nixpkgs/stable).
 
 If you encounter problems, please report them on the [`Discourse`](https://discourse.nixos.org), the [Matrix room](https://matrix.to/#/%23nix:nixos.org), or on the [`#nixos` channel on Libera.Chat](irc://irc.libera.chat/#nixos). Alternatively, consider [contributing to this manual](#chap-contributing). Bugs should be reported in [NixOS’ GitHub issue tracker](https://github.com/NixOS/nixpkgs/issues).
 
diff --git a/nixos/doc/manual/release-notes/rl-1404.section.md b/nixos/doc/manual/release-notes/rl-1404.section.md
index ae88f02747f8..ca67566cc50c 100644
--- a/nixos/doc/manual/release-notes/rl-1404.section.md
+++ b/nixos/doc/manual/release-notes/rl-1404.section.md
@@ -14,7 +14,7 @@ This is the second stable release branch of NixOS. In addition to numerous new a
 
 - GNOME 3.10 experimental support has been added.
 
-- Nix has been updated to 1.7 ([details](https://nixos.org/nix/manual/#ssec-relnotes-1.7)).
+- Nix has been updated to 1.7 ([details](https://nix.dev/manual/nix/stable/#ssec-relnotes-1.7)).
 
 - NixOS now supports fully declarative management of users and groups. If you set `users.mutableUsers` to `false`, then the contents of `/etc/passwd` and `/etc/group` will be [congruent](https://www.usenix.org/legacy/event/lisa02/tech/full_papers/traugott/traugott_html/) to your NixOS configuration. For instance, if you remove a user from `users.extraUsers` and run `nixos-rebuild`, the user account will cease to exist. Also, imperative commands for managing users and groups, such as `useradd`, are no longer available. If `users.mutableUsers` is `true` (the default), then behaviour is unchanged from NixOS 13.10.
 
diff --git a/nixos/doc/manual/release-notes/rl-1603.section.md b/nixos/doc/manual/release-notes/rl-1603.section.md
index cb0da1f8aec9..0938b8b77001 100644
--- a/nixos/doc/manual/release-notes/rl-1603.section.md
+++ b/nixos/doc/manual/release-notes/rl-1603.section.md
@@ -12,7 +12,7 @@ In addition to numerous new and upgraded packages, this release has the followin
 
 - Binutils 2.26 (was 2.23.1). See \#909
 
-- Improved support for ensuring [bitwise reproducible builds](https://reproducible-builds.org/). For example, `stdenv` now sets the environment variable `SOURCE_DATE_EPOCH` to a deterministic value, and Nix has [gained an option](https://nixos.org/nix/manual/#ssec-relnotes-1.11) to repeat a build a number of times to test determinism. An ongoing project, the goal of exact reproducibility is to allow binaries to be verified independently (e.g., a user might only trust binaries that appear in three independent binary caches).
+- Improved support for ensuring [bitwise reproducible builds](https://reproducible-builds.org/). For example, `stdenv` now sets the environment variable `SOURCE_DATE_EPOCH` to a deterministic value, and Nix has [gained an option](https://nix.dev/manual/nix/stable/#ssec-relnotes-1.11) to repeat a build a number of times to test determinism. An ongoing project, the goal of exact reproducibility is to allow binaries to be verified independently (e.g., a user might only trust binaries that appear in three independent binary caches).
 
 - Perl 5.22.
 
diff --git a/nixos/doc/manual/release-notes/rl-1803.section.md b/nixos/doc/manual/release-notes/rl-1803.section.md
index 7038b5ebd254..1152d5ab55d1 100644
--- a/nixos/doc/manual/release-notes/rl-1803.section.md
+++ b/nixos/doc/manual/release-notes/rl-1803.section.md
@@ -8,7 +8,7 @@ In addition to numerous new and upgraded packages, this release has the followin
 
 - Platform support: x86_64-linux and x86_64-darwin since release time (the latter isn't NixOS, really). Binaries for aarch64-linux are available, but no channel exists yet, as it's waiting for some test fixes, etc.
 
-- Nix now defaults to 2.0; see its [release notes](https://nixos.org/nix/manual/#ssec-relnotes-2.0).
+- Nix now defaults to 2.0; see its [release notes](https://nix.dev/manual/nix/stable/#ssec-relnotes-2.0).
 
 - Core version changes: linux: 4.9 -\> 4.14, glibc: 2.25 -\> 2.26, gcc: 6 -\> 7, systemd: 234 -\> 237.
 
diff --git a/nixos/doc/manual/release-notes/rl-1809.section.md b/nixos/doc/manual/release-notes/rl-1809.section.md
index efaf86720a0e..6d4f9e631a01 100644
--- a/nixos/doc/manual/release-notes/rl-1809.section.md
+++ b/nixos/doc/manual/release-notes/rl-1809.section.md
@@ -8,7 +8,7 @@ In addition to numerous new and upgraded packages, this release has the followin
 
 - Platform support: x86_64-linux and x86_64-darwin as always. Support for aarch64-linux is as with the previous releases, not equivalent to the x86-64-linux release, but with efforts to reach parity.
 
-- Nix has been updated to 2.1; see its [release notes](https://nixos.org/nix/manual/#ssec-relnotes-2.1).
+- Nix has been updated to 2.1; see its [release notes](https://nix.dev/manual/nix/stable/#ssec-relnotes-2.1).
 
 - Core versions: linux: 4.14 LTS (unchanged), glibc: 2.26 → 2.27, gcc: 7 (unchanged), systemd: 237 → 239.
 
diff --git a/nixos/doc/manual/release-notes/rl-1909.section.md b/nixos/doc/manual/release-notes/rl-1909.section.md
index 49fc98c313ac..c6d41a51e104 100644
--- a/nixos/doc/manual/release-notes/rl-1909.section.md
+++ b/nixos/doc/manual/release-notes/rl-1909.section.md
@@ -6,7 +6,7 @@ In addition to numerous new and upgraded packages, this release has the followin
 
 - End of support is planned for end of April 2020, handing over to 20.03.
 
-- Nix has been updated to 2.3; see its [release notes](https://nixos.org/nix/manual/#ssec-relnotes-2.3).
+- Nix has been updated to 2.3; see its [release notes](https://nix.dev/manual/nix/stable/#ssec-relnotes-2.3).
 
 - Core version changes:
 
diff --git a/nixos/doc/manual/release-notes/rl-2205.section.md b/nixos/doc/manual/release-notes/rl-2205.section.md
index 0cecbad5a4af..9c40bfd0eb3f 100644
--- a/nixos/doc/manual/release-notes/rl-2205.section.md
+++ b/nixos/doc/manual/release-notes/rl-2205.section.md
@@ -10,11 +10,11 @@ In addition to numerous new and upgraded packages, this release has the followin
   for Flakes, but also marks the `nix` command as experimental which now has to
   be enabled via the configuration explicitly. For more information and
   instructions for upgrades, see the
-  release notes for [nix-2.4](https://nixos.org/manual/nix/stable/release-notes/rl-2.4.html),
-  [nix-2.5](https://nixos.org/manual/nix/stable/release-notes/rl-2.5.html),
-  [nix-2.6](https://nixos.org/manual/nix/stable/release-notes/rl-2.6.html),
-  [nix-2.7](https://nixos.org/manual/nix/stable/release-notes/rl-2.7.html) and
-  [nix-2.8](https://nixos.org/manual/nix/stable/release-notes/rl-2.8.html)
+  release notes for [nix-2.4](https://nix.dev/manual/nix/stable/release-notes/rl-2.4.html),
+  [nix-2.5](https://nix.dev/manual/nix/stable/release-notes/rl-2.5.html),
+  [nix-2.6](https://nix.dev/manual/nix/stable/release-notes/rl-2.6.html),
+  [nix-2.7](https://nix.dev/manual/nix/stable/release-notes/rl-2.7.html) and
+  [nix-2.8](https://nix.dev/manual/nix/stable/release-notes/rl-2.8.html)
 
 - The `firefox` browser on `x86_64-linux` now makes use of profile-guided
   optimisation, resulting in a much more responsive browsing experience.
diff --git a/nixos/doc/manual/release-notes/rl-2211.section.md b/nixos/doc/manual/release-notes/rl-2211.section.md
index 4e7004dd0155..d7cec6593676 100644
--- a/nixos/doc/manual/release-notes/rl-2211.section.md
+++ b/nixos/doc/manual/release-notes/rl-2211.section.md
@@ -66,7 +66,7 @@ In addition to numerous new and upgraded packages, this release includes the fol
 
 ## Notable version updates {#sec-release-22.11-version-updates}
 
-- Nix has been upgraded from v2.8.1 to v2.11.0. For more information, please see the release notes for [2.9](https://nixos.org/manual/nix/stable/release-notes/rl-2.9.html), [2.10](https://nixos.org/manual/nix/stable/release-notes/rl-2.10.html) and [2.11](https://nixos.org/manual/nix/stable/release-notes/rl-2.11.html).
+- Nix has been upgraded from v2.8.1 to v2.11.0. For more information, please see the release notes for [2.9](https://nix.dev/manual/nix/stable/release-notes/rl-2.9.html), [2.10](https://nix.dev/manual/nix/stable/release-notes/rl-2.10.html) and [2.11](https://nix.dev/manual/nix/stable/release-notes/rl-2.11.html).
 
 - OpenSSL now defaults to OpenSSL 3, updated from 1.1.1.
 
diff --git a/nixos/doc/manual/release-notes/rl-2305.section.md b/nixos/doc/manual/release-notes/rl-2305.section.md
index d791ffe57acf..6d0e7551f481 100644
--- a/nixos/doc/manual/release-notes/rl-2305.section.md
+++ b/nixos/doc/manual/release-notes/rl-2305.section.md
@@ -12,7 +12,7 @@ To upgrade to the latest release, follow the [upgrade chapter](https://nixos.org
 
 In addition to numerous new and updated packages, this release has the following highlights:
 
-- The default [Nix](https://github.com/NixOS/nix) version was updated from 2.11 to 2.13. In particular, this includes a [small language alteration](https://github.com/NixOS/nix/issues/8259) in the way floats are represented in `builtins.toJSON`. See the release notes for [2.12](https://nixos.org/manual/nix/stable/release-notes/rl-2.12.html) and [2.13](https://nixos.org/manual/nix/unstable/release-notes/rl-2.13.html) for more information.
+- The default [Nix](https://github.com/NixOS/nix) version was updated from 2.11 to 2.13. In particular, this includes a [small language alteration](https://github.com/NixOS/nix/issues/8259) in the way floats are represented in `builtins.toJSON`. See the release notes for [2.12](https://nix.dev/manual/nix/stable/release-notes/rl-2.12.html) and [2.13](https://nix.dev/manual/nix/unstable/release-notes/rl-2.13.html) for more information.
 
 - The default [Linux Kernel](https://kernel.org/) was updated from version 5.15 to 6.1, see [Kernelnewbies](https://kernelnewbies.org/Linux_6.1) for what has changed. All Kernels currently shown on [kernel.org](https://kernel.org/) are available.
 
diff --git a/nixos/doc/manual/release-notes/rl-2311.section.md b/nixos/doc/manual/release-notes/rl-2311.section.md
index b88399ba8da4..ea6a9fd3d9ce 100644
--- a/nixos/doc/manual/release-notes/rl-2311.section.md
+++ b/nixos/doc/manual/release-notes/rl-2311.section.md
@@ -752,7 +752,7 @@ Make sure to also check the many updates in the [Nixpkgs library](#sec-release-2
   the lazier behavior, consider using
   [`lib.lists.foldl`](https://nixos.org/manual/nixpkgs/stable#function-library-lib.lists.foldl)
   or
-  [`builtins.foldl'`](https://nixos.org/manual/nix/stable/language/builtins.html#builtins-foldl')
+  [`builtins.foldl'`](https://nix.dev/manual/nix/stable/language/builtins.html#builtins-foldl')
   instead.
 
 -  Now `magma` defaults to `magma-hip` instead of `magma-cuda`. It also
@@ -1337,7 +1337,7 @@ Make sure to also check the many updates in the [Nixpkgs library](#sec-release-2
   the lazier behavior, consider using
   [`lib.lists.foldl`](https://nixos.org/manual/nixpkgs/stable#function-library-lib.lists.foldl)
   or
-  [`builtins.foldl'`](https://nixos.org/manual/nix/stable/language/builtins.html#builtins-foldl')
+  [`builtins.foldl'`](https://nix.dev/manual/nix/stable/language/builtins.html#builtins-foldl')
   instead.
 - [`lib.attrsets.foldlAttrs`](https://nixos.org/manual/nixpkgs/stable#function-library-lib.attrsets.foldlAttrs)
   now always evaluates the initial accumulator argument first.
diff --git a/nixos/doc/manual/release-notes/rl-2405.section.md b/nixos/doc/manual/release-notes/rl-2405.section.md
index 7f2e0f622c62..39c702a78b03 100644
--- a/nixos/doc/manual/release-notes/rl-2405.section.md
+++ b/nixos/doc/manual/release-notes/rl-2405.section.md
@@ -804,7 +804,7 @@ New functions:
 - [`lib.trivial.xor`](https://nixos.org/manual/nixpkgs/unstable#function-library-lib.trivial.xor): Boolean "exclusive or"
 - [`lib.lists.ifilter0`](https://nixos.org/manual/nixpkgs/unstable#function-library-lib.lists.ifilter0): Filter a list for elements that satisfy a predicate function. The predicate function is called with both the index and value for each element.
 - [`lib.lists.sortOn`](https://nixos.org/manual/nixpkgs/unstable#function-library-lib.lists.sortOn): Sort a list based on the default comparison of a derived property.
-- [`lib.path.hasStorePathPrefix`](https://nixos.org/manual/nixpkgs/unstable#function-library-lib.path.hasStorePathPrefix): Whether a [path](https://nixos.org/manual/nix/stable/language/values.html#type-path) has a [store path](https://nixos.org/manual/nix/stable/store/store-path.html#store-path) as a prefix.
+- [`lib.path.hasStorePathPrefix`](https://nixos.org/manual/nixpkgs/unstable#function-library-lib.path.hasStorePathPrefix): Whether a [path](https://nix.dev/manual/nix/stable/language/values.html#type-path) has a [store path](https://nix.dev/manual/nix/stable/store/store-path.html#store-path) as a prefix.
 - [`lib.filesystem.packagesFromDirectoryRecursive`](https://nixos.org/manual/nixpkgs/unstable#function-library-lib.filesystem.packagesFromDirectoryRecursive): Transform a directory tree containing package files suitable for `callPackage` into a matching nested attribute set of derivations.
 - [`lib.fileset.toList`](https://nixos.org/manual/nixpkgs/unstable#function-library-lib.fileset.toList): The list of file paths contained in a given file set.
 - [`lib.fileset.maybeMissing`](https://nixos.org/manual/nixpkgs/unstable#function-library-lib.fileset.maybeMissing): Create a file set from a path that may or may not exist.
diff --git a/nixos/modules/config/nix.nix b/nixos/modules/config/nix.nix
index 9dfc4a1e664e..55e7520dce8a 100644
--- a/nixos/modules/config/nix.nix
+++ b/nixos/modules/config/nix.nix
@@ -350,7 +350,7 @@ in
         '';
         description = ''
           Configuration for Nix, see
-          <https://nixos.org/manual/nix/stable/command-ref/conf-file.html> or
+          <https://nix.dev/manual/nix/stable/command-ref/conf-file.html> or
           {manpage}`nix.conf(5)` for available options.
           The value declared here will be translated directly to the key-value pairs Nix expects.
 
diff --git a/nixos/modules/services/misc/nix-gc.nix b/nixos/modules/services/misc/nix-gc.nix
index d2a7f0bf433e..54e664deffd5 100644
--- a/nixos/modules/services/misc/nix-gc.nix
+++ b/nixos/modules/services/misc/nix-gc.nix
@@ -65,7 +65,7 @@ in
         example = "--max-freed $((64 * 1024**3))";
         type = lib.types.singleLineStr;
         description = ''
-          Options given to [`nix-collect-garbage`](https://nixos.org/manual/nix/stable/command-ref/nix-collect-garbage) when the garbage collector is run automatically.
+          Options given to [`nix-collect-garbage`](https://nix.dev/manual/nix/stable/command-ref/nix-collect-garbage) when the garbage collector is run automatically.
         '';
       };
 
diff --git a/pkgs/README.md b/pkgs/README.md
index 9a2507d3238c..58e6a065ea6f 100644
--- a/pkgs/README.md
+++ b/pkgs/README.md
@@ -148,7 +148,7 @@ To add a package to Nixpkgs:
 
    - All other [`meta`](https://nixos.org/manual/nixpkgs/stable/#chap-meta) attributes are optional, but it’s still a good idea to provide at least the `description`, `homepage` and [`license`](https://nixos.org/manual/nixpkgs/stable/#sec-meta-license).
 
-   - The exact syntax and semantics of the Nix expression language, including the built-in functions, are [Nix language reference](https://nixos.org/manual/nix/stable/language/).
+   - The exact syntax and semantics of the Nix expression language, including the built-in functions, are [Nix language reference](https://nix.dev/manual/nix/stable/language/).
 
 5. To test whether the package builds, run the following command from the root of the nixpkgs source tree:
 
@@ -517,7 +517,7 @@ See the Nixpkgs manual for more details on [standard meta-attributes](https://ni
 
 ## Import From Derivation
 
-[Import From Derivation](https://nixos.org/manual/nix/unstable/language/import-from-derivation) (IFD) is disallowed in Nixpkgs for performance reasons:
+[Import From Derivation](https://nix.dev/manual/nix/unstable/language/import-from-derivation) (IFD) is disallowed in Nixpkgs for performance reasons:
 [Hydra](https://github.com/NixOS/hydra) evaluates the entire package set, and sequential builds during evaluation would increase evaluation times to become impractical.
 
 Import From Derivation can be worked around in some cases by committing generated intermediate files to version control and reading those instead.
diff --git a/pkgs/build-support/fetchgit/default.nix b/pkgs/build-support/fetchgit/default.nix
index 45c7599b1c74..259135dea070 100644
--- a/pkgs/build-support/fetchgit/default.nix
+++ b/pkgs/build-support/fetchgit/default.nix
@@ -57,7 +57,7 @@ lib.makeOverridable (
       fetchLFS ? false,
       # Shell code to build a netrc file for BASIC auth
       netrcPhase ? null,
-      # Impure env vars (https://nixos.org/nix/manual/#sec-advanced-attributes)
+      # Impure env vars (https://nix.dev/manual/nix/stable/#sec-advanced-attributes)
       # needed for netrcPhase
       netrcImpureEnvVars ? [ ],
       meta ? { },
diff --git a/pkgs/build-support/fetchurl/default.nix b/pkgs/build-support/fetchurl/default.nix
index d524c760c1a3..bde61149370a 100644
--- a/pkgs/build-support/fetchurl/default.nix
+++ b/pkgs/build-support/fetchurl/default.nix
@@ -92,7 +92,7 @@ in
   # Shell code to build a netrc file for BASIC auth
   netrcPhase ? null,
 
-  # Impure env vars (https://nixos.org/nix/manual/#sec-advanced-attributes)
+  # Impure env vars (https://nix.dev/manual/nix/stable/#sec-advanced-attributes)
   # needed for netrcPhase
   netrcImpureEnvVars ? [ ],
 
diff --git a/pkgs/build-support/replace-vars/replace-vars-with.nix b/pkgs/build-support/replace-vars/replace-vars-with.nix
index c863c6fb617f..5c1395661007 100644
--- a/pkgs/build-support/replace-vars/replace-vars-with.nix
+++ b/pkgs/build-support/replace-vars/replace-vars-with.nix
@@ -16,7 +16,7 @@
 
   # Inputs
 
-  `src` ([Store Path](https://nixos.org/manual/nix/latest/store/store-path.html#store-path) String)
+  `src` ([Store Path](https://nix.dev/manual/nix/latest/store/store-path.html#store-path) String)
   : The file in which to replace variables.
 
   `replacements` (AttrsOf String)
diff --git a/pkgs/build-support/replace-vars/replace-vars.nix b/pkgs/build-support/replace-vars/replace-vars.nix
index 4c9241187b82..3c08b0986103 100644
--- a/pkgs/build-support/replace-vars/replace-vars.nix
+++ b/pkgs/build-support/replace-vars/replace-vars.nix
@@ -16,7 +16,7 @@
 
   # Inputs
 
-  `src` ([Store Path](https://nixos.org/manual/nix/latest/store/store-path.html#store-path) String)
+  `src` ([Store Path](https://nix.dev/manual/nix/latest/store/store-path.html#store-path) String)
   : The file in which to replace variables.
 
   `replacements` (AttrsOf String)
diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
index a411dbc2adea..c5d354f7a6db 100644
--- a/pkgs/stdenv/generic/make-derivation.nix
+++ b/pkgs/stdenv/generic/make-derivation.nix
@@ -60,7 +60,7 @@ let
     :::{.note}
     This is used as the fundamental building block of most other functions in Nixpkgs for creating derivations.
 
-    Most arguments are also passed through to the underlying call of [`derivation`](https://nixos.org/manual/nix/stable/language/derivations).
+    Most arguments are also passed through to the underlying call of [`derivation`](https://nix.dev/manual/nix/stable/language/derivations).
     :::
   */
   mkDerivation = fnOrAttrs: makeDerivationExtensible (toFunction fnOrAttrs);
@@ -304,7 +304,7 @@ let
     # * https://nixos.org/manual/nixpkgs/stable/#sec-using-stdenv
     #   Details on how to use this mkDerivation function
     #
-    # * https://nixos.org/manual/nix/stable/expressions/derivations.html#derivations
+    # * https://nix.dev/manual/nix/stable/expressions/derivations.html#derivations
     #   Explanation about derivations in general
     {
 
@@ -766,10 +766,10 @@ let
     # * https://nixos.org/manual/nixpkgs/stable/#sec-using-stdenv
     #   Details on how to use this mkDerivation function
     #
-    # * https://nixos.org/manual/nix/stable/expressions/derivations.html#derivations
+    # * https://nix.dev/manual/nix/stable/expressions/derivations.html#derivations
     #   Explanation about derivations in general
     #
-    # * [package attributes]: https://nixos.org/manual/nix/stable/glossary#package-attribute-set
+    # * [package attributes]: https://nix.dev/manual/nix/stable/glossary#package-attribute-set
     {
 
       # Configure Phase
diff --git a/pkgs/test/auto-patchelf-hook/package.nix b/pkgs/test/auto-patchelf-hook/package.nix
index 79bab058fc1b..b64562c0dcd7 100644
--- a/pkgs/test/auto-patchelf-hook/package.nix
+++ b/pkgs/test/auto-patchelf-hook/package.nix
@@ -12,7 +12,7 @@
   curl,
   # This test checks that the behavior of autoPatchelfHook is correct whether
   # __structuredAttrs
-  # (https://nixos.org/manual/nix/stable/language/advanced-attributes#adv-attr-structuredAttrs)
+  # (https://nix.dev/manual/nix/stable/language/advanced-attributes#adv-attr-structuredAttrs)
   # is set or not. Hence __structuredAttrs is provided as a parameter.
   __structuredAttrs,
 }:
