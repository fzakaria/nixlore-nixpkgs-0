From: "britter" <britter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: maven: proposal to start building from source
Date: Mon, 07 Dec 2026 11:27:42 +0000
Message-ID: <598721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/598721
X-GitHub-Login: britter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary

`pkgs.maven` is currently build from upstream's binary distribution. 
I've created a source bootstrap, that builds a full maven distribution from Java sources using a generic Java builder called `buildJavaPackage`.
My proposal is to upstream this source bootstrap into nixpkgs.

- repository: https://github.com/britter/nix-maven-bootstrap
- blog post: https://britter.dev/blog/2026/12/03/nix-maven-bootstrap

## Status quo

- [`pkgs.maven`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/ma/maven/package.nix) is built by unpacking the upstream's binary release tarball.
- ~70 packages use `maven.buildMavenPackage`, which runs `mvn` to fetch and resolve dependencies, and call the java compiler and other build time tools via plugins.
- `doc/language-frameworks/java.section.md` describes Ant-based builds, but there's no general purpose `javac` builder.
- #509571 has been an attempt of implementing a Maven bootstrap, but it stalled.

## Prototype

The prototype is build around [`buildJavaPackage`](https://github.com/britter/nix-maven-bootstrap/tree/main/pkgs/build-java-package) a generic builder based on `stdenvNoCC.mkDerivation` that only needs a JDK. It exposes `compileDependencies`, `runtimeDependencies` and `compileOnlyDependencies` to assemble classpaths for compilation and runtime. In addition it supports annotation processing via `annotationProcessorDependencies` and `annotationProcessors`.

In order to build Maven, we also need some build time tooling that upstream wraps into Maven plugins (which we obviously can't run). The prototype therefore uses setup-hooks to implement the required functionality:

- [`modello`](https://github.com/britter/nix-maven-bootstrap/blob/main/pkgs/by-name/mo/modello/package.nix) is a code generator that generates model classes from `.mdo` files. The modello hook, bundle modello's CLI and calls it like an ordinary Java program.
- Maven writes a `pom.properties` file that Maven's CLI reads in again to render the version number in `mvn --version`. The [`maven-pom-hook`](github.com/britter/nix-maven-bootstrap/blob/main/pkgs/by-name/ma/maven-pom-hook/setup-hook.sh) replicates this behavior.
- [`filter-resources-hook`](github.com/britter/nix-maven-bootstrap/blob/main/pkgs/by-name/ma/maven-pom-hook/setup-hook.sh) substitutes `${placeholder}` values, e.g. in `build.properties`
- [`plexus-metadata-generator`](https://github.com/britter/nix-maven-bootstrap/blob/main/pkgs/by-name/ma/maven-pom-hook/setup-hook.sh) is used to generate legacy Plexus `component.xml` files for the maven-compat modules. These are required by Maven's plexus DI container to discover components.

Using this tooling, the prototype [assembles the full runtime classpath of the Maven distribution](github.com/britter/nix-maven-bootstrap/blob/main/pkgs/by-name/ma/maven/package.nix) bottom up. Since some of the modules are part of reactor builds, this needed to be modelled in some way. The prototype represents each reactor build as a single top level package and exposes reactor modules via `passthru.modules`.

Finally the Maven distribution is assembled by linking the output jars of component packages in the right places inside of maven's `$out`.

## Verification

The prototype has some verification, but they are not as extensive as running a full `nixpkgs-review` on a PR that has all the code.

- The prototype flake exposes and overlay that can be used to replace nixpkgs` Maven with the source built maven. I've tried this in my flake and did not run into issues. But I also don't use a lot of packages that are built with Maven.
- A [`distribution-compare`](https://github.com/britter/nix-maven-bootstrap/blob/main/pkgs/by-name/ma/maven/distribution-compare.nix) tests compares the source build with the upstream release tarball (see below for known deviations)
- A couple of package [smoke tests](https://github.com/britter/nix-maven-bootstrap/blob/main/pkgs/by-name/ma/maven-pom-hook/setup-hook.sh) rebuild packages from nixpkgs using the source build: `cfr`, `jol`, `secp2561-jdk`, `sqlline` `zxing`, `h2`, `checkstyle`, and `mariadb-connector-java`.

## Known deviations

The prototype does not procude a byte-identical distribution (and maybe it shouldn't):

- Some jars lack `module-info.class` files which are produced by the upstream build tooling. I think it's possible to replicated this using setup hooks, but it's not strictly required to build a working distribution.
- Some additional resource files, such as (`META-INF/DEPENDENCIES`, `LICENSE`, `NOTICE`) and a few packaging files (guava's proguard configs, sisu's `overview.html`) are absent.
- The embedded pom.xml files are copied verbatim from the source and are therefore not processed like maven-installed poms.
- The compiled byte-code is different because the prototype builds everything with `pkgs.jdk` where as the components in the upstream distribution are build by various JDKs depending on how they have been released by their maintainers.
- I was unable to find SCM locations for `servlet-api:2.5` and `aopalliance`, hence the prototype builds them from their sources jars which are loaded from Maven Central. Maybe a more thorough search will turn up better source locations.
- A few compile time dependencies are still pinned from binaries loaded from Maven Central. I did this to reduce the scope. Anything that ends up in `lib/` and `boot/` is built from source.

## Proposed upstreaming

For upstreaming, I would keep everything private to the Maven package for now. In other words, I would not expose `buildJavaPackage` or any or the Java packages via `pkgs`, at least not initially. For landing this initially I would also pin all components to their version as used by the Maven distribution (see Questions for more about component versions).

Once we've verified the source build behaves as intended, and there is demand from the community we can decide whether we want to promote `buildJavaPackage` and/or any of the components to top level. Once we have done that, we can start a broader discussion on how to replace Maven FODs with inputs build from source.

## Questions

- Is this even wanted in nixpkgs, and is @NixOS/java willing to maintain this? I will certainly help out, but it adds a considerable amount of new packages.
- How do we deal with component versions and component version updates? Do we pin them to Maven distribution versions? Or do we update them to their latest minor like we do for other packages?
- What does the process of updating to a new Maven release look like? Right now that would be updating the SCM rev for the maven package and then calculating the distribution dependency graph and making sure all transitive versions are up to date.
- Should the builder use stdenv attributes (`buildInputs`, `nativeBuildInputs`, `propagatedBuildInputs`)? Currently I don't think it's possible to construct classpaths the way we need it, but maybe somebody has an idea. As long as we keep `buildJavaPackage` private, this can still be changed later.
- Java version and reproducible jars: The prototype uses `pkgs.jdk` which defaults to Jdk 17 at the time of writing which has reproducibility built in. Do we want to use different JDKs, per component so we are closer to upstream? This would require making sure Jars are reproducible. Maybe we can reuse prior art, such as `stripJavaArchivesHook`.

## Out of scope

- [`pkgs.maven_4`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/ma/maven/package.nix) - The next major release of Maven is currently being developed but has not reached GA yet. We expect Maven 3.x to be the dominant version being used for some time.

## AI Disclosure

The code in the prototype repository was written with AI assistance.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/598721
