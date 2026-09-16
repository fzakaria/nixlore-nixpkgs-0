From: "Asqiir" <Asqiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: jabref
Date: Wed, 16 Sep 2026 08:49:22 +0000
Message-ID: <563818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/563818
X-GitHub-Login: Asqiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce


The exact package I can't get to build: `jabref-6.0-alpha.4`, like this

```
❯ nix shell nixpkgs\#jabref
jabref> Running phase: unpackPhase
jabref> unpacking source archive /nix/store/ffj3641dkl8dbp9zwmg1x7nw3l31x9iv-source
jabref> source root is source
jabref> Running phase: patchPhase
jabref> /build/source/jablib /build/source
jabref> /build/source
jabref> Running phase: updateAutotoolsGnuConfigScriptsPhase
jabref> Running phase: configurePhase
jabref> /build/tmp.qqOViM84uR /build/source
jabref> /build/source
jabref> Certificate was added to keystore
jabref> no configure script, doing nothing
jabref> Running phase: buildPhase
jabref> Welcome to Gradle 9.7.1!
jabref> Here are the highlights of this release:
jabref>  - Isolated Projects graduates to incubating
jabref>  - Broader Configuration Cache compatibility
jabref>  - Resilient Sync helps you fix broken builds
jabref>  - More source locations in problem reports
jabref> For more details see https://docs.gradle.org/9.7.1/release-notes.html
jabref> To honour the JVM settings for this build a single-use Daemon process will be forked. For more on this, please refer to https://docs.gradle.org/9.7.1/userguide/gradle_daemon.html#sec:disabling_the_daemon in the Gradle documentation.
jabref> Daemon will be stopped at the end of the build
jabref> Configuration on demand is an incubating feature.
jabref> FAILURE: Build failed with an exception.
jabref> * Where:
jabref> Settings file '/build/source/settings.gradle.kts' line: 22
jabref> * What went wrong:
jabref> Error resolving plugin [id: 'org.jabref.gradle.build']
jabref> > A problem occurred configuring project ':build-logic'.
jabref>    > Could not resolve all artifacts for configuration 'classpath'.
jabref>       > Could not find org.jetbrains.kotlin:kotlin-stdlib:2.4.0.
jabref>         Searched in the following locations:
jabref>           - https://plugins.gradle.org/m2/org/jetbrains/kotlin/kotlin-stdlib/2.4.0/kotlin-stdlib-2.4.0.pom
jabref>         Required by:
jabref>             buildscript of project ':build-logic'
jabref>       > Could not find org.jetbrains.kotlin:kotlin-stdlib:2.4.0.
jabref>         Searched in the following locations:
jabref>           - https://plugins.gradle.org/m2/org/jetbrains/kotlin/kotlin-stdlib/2.4.0/kotlin-stdlib-2.4.0.pom
jabref>         Required by:
jabref>             buildscript of project ':build-logic' > org.gradle.kotlin.kotlin-dsl:org.gradle.kotlin.kotlin-dsl.gradle.plugin:6.4.2 > org.gradle.kotlin:gradle-kotlin-dsl-plugins:6.4.2
jabref> * Try:
jabref> > If the artifact you are trying to retrieve can be found in the repository but without metadata in 'Maven POM' format, you need to adjust the 'metadataSources { ... }' of the repository declaration.
jabref> > Run with --stacktrace option to get the stack trace.
jabref> > Run with --info or --debug option to get more log output.
jabref> > Run with --scan to get full insights from a Build Scan (powered by Develocity).
jabref> > Get more help at https://help.gradle.org.
jabref> BUILD FAILED in 16s
error: builder for '/nix/store/8qz0ga1jbvjf9j2k5ckq0n6f6l54b461-jabref-6.0-alpha.4.drv' failed with exit code 1;
       last 25 log lines:
       > Settings file '/build/source/settings.gradle.kts' line: 22
       >
       > * What went wrong:
       > Error resolving plugin [id: 'org.jabref.gradle.build']
       > > A problem occurred configuring project ':build-logic'.
       >    > Could not resolve all artifacts for configuration 'classpath'.
       >       > Could not find org.jetbrains.kotlin:kotlin-stdlib:2.4.0.
       >         Searched in the following locations:
       >           - https://plugins.gradle.org/m2/org/jetbrains/kotlin/kotlin-stdlib/2.4.0/kotlin-stdlib-2.4.0.pom
       >         Required by:
       >             buildscript of project ':build-logic'
       >       > Could not find org.jetbrains.kotlin:kotlin-stdlib:2.4.0.
       >         Searched in the following locations:
       >           - https://plugins.gradle.org/m2/org/jetbrains/kotlin/kotlin-stdlib/2.4.0/kotlin-stdlib-2.4.0.pom
       >         Required by:
       >             buildscript of project ':build-logic' > org.gradle.kotlin.kotlin-dsl:org.gradle.kotlin.kotlin-dsl.gradle.plugin:6.4.2 > org.gradle.kotlin:gradle-kotlin-dsl-plugins:6.4.2
       >
       > * Try:
       > > If the artifact you are trying to retrieve can be found in the repository but without metadata in 'Maven POM' format, you need to adjust the 'metadataSources { ... }' of the repository declaration.
       > > Run with --stacktrace option to get the stack trace.
       > > Run with --info or --debug option to get more log output.
       > > Run with --scan to get full insights from a Build Scan (powered by Develocity).
       > > Get more help at https://help.gradle.org.
       >
       > BUILD FAILED in 16s
       For full logs, run:
               nix log /nix/store/8qz0ga1jbvjf9j2k5ckq0n6f6l54b461-jabref-6.0-alpha.4.drv
```

This is the nix I use:

```
❯ nix --version
nix (Lix, like Nix) 2.95.2
System type: x86_64-linux
Additional system types: aarch64-linux, i686-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/me/.config/nix/nix.conf:/nix/store/6rilnyr0qj4q7fd29c0blq44bi86px6b-plasma-workspace-6.7.3/etc/xdg/nix/nix.conf:/nix/store/01cjrihwdl6dhp29vzg2070shvv1ylya-kglobalacceld-6.7.3/etc/xdg/nix/nix.conf:/nix/store/cm9sgq6pxgzm9dhqifilwjj1k2p8zxm1-baloo-6.28.0/etc/xdg/nix/nix.conf:/home/me/.config/kdedefaults/nix/nix.conf:/home/me/.config/kdedefaults/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/me/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/me/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/me/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
```


### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/345285385

### Relevant log output

```console
Running phase: configurePhase
/build/tmp.W4foAtNCgt /build/source
/build/source
Certificate was added to keystore
no configure script, doing nothing
Running phase: buildPhase

Welcome to Gradle 9.7.1!

Here are the highlights of this release:
 - Isolated Projects graduates to incubating
 - Broader Configuration Cache compatibility
 - Resilient Sync helps you fix broken builds
 - More source locations in problem reports

For more details see https://docs.gradle.org/9.7.1/release-notes.html

To honour the JVM settings for this build a single-use Daemon process will be forked. For more on this, please refer to https://docs.gradle.org/9.7.1/userguide/gradle_daemon.html#sec:disabling_the_daemon in the Gradle documentation.
Daemon will be stopped at the end of the build 
Configuration on demand is an incubating feature.

FAILURE: Build failed with an exception.

* Where:
Settings file '/build/source/settings.gradle.kts' line: 22

* What went wrong:
Error resolving plugin [id: 'org.jabref.gradle.build']
> A problem occurred configuring project ':build-logic'.
   > Could not resolve all artifacts for configuration 'classpath'.
      > Could not find org.jetbrains.kotlin:kotlin-stdlib:2.4.0.
        Searched in the following locations:
          - https://plugins.gradle.org/m2/org/jetbrains/kotlin/kotlin-stdlib/2.4.0/kotlin-stdlib-2.4.0.pom
        Required by:
            buildscript of project ':build-logic'
      > Could not find org.jetbrains.kotlin:kotlin-stdlib:2.4.0.
        Searched in the following locations:
          - https://plugins.gradle.org/m2/org/jetbrains/kotlin/kotlin-stdlib/2.4.0/kotlin-stdlib-2.4.0.pom
        Required by:
            buildscript of project ':build-logic' > org.gradle.kotlin.kotlin-dsl:org.gradle.kotlin.kotlin-dsl.gradle.plugin:6.4.2 > org.gradle.kotlin:gradle-kotlin-dsl-plugins:6.4.2

* Try:
> If the artifact you are trying to retrieve can be found in the repository but without metadata in 'Maven POM' format, you need to adjust the 'metadataSources { ... }' of the repository declaration.
> Run with --stacktrace option to get the stack trace.
> Run with --info or --debug option to get more log output.
> Run with --scan to get full insights from a Build Scan (powered by Develocity).
> Get more help at https://help.gradle.org.

BUILD FAILED in 14s
```

### Additional context

The Hydra Job status is actually quite interesting

* the nixos build job is successful (https://hydra.nixos.org/build/345834309)
* but the nixpkgs build job fails (https://hydra.nixos.org/build/345285385), with a fail very similar to what I experience

I tried to install jabref using home-manager (standalone), I do not know why it behaves like nixpkgs, not like nixos.

### System metadata

```
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.38, NixOS, 26.11 (Zokor), 26.11.20260913.ef34387`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.95.2
System type: x86_64-linux
Additional system types: aarch64-linux, i686-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/me/.config/nix/nix.conf:/nix/store/6rilnyr0qj4q7fd29c0blq44bi86px6b-plasma-workspace-6.7.3/etc/xdg/nix/nix.conf:/nix/store/01cjrihwdl6dhp29vzg2070shvv1ylya-kglobalacceld-6.7.3/etc/xdg/nix/nix.conf:/nix/store/cm9sgq6pxgzm9dhqifilwjj1k2p8zxm1-baloo-6.28.0/etc/xdg/nix/nix.conf:/home/me/.config/kdedefaults/nix/nix.conf:/home/me/.config/kdedefaults/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/me/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/me/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/me/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/msw62db9850glriyz7dym1hqjbk69xm8-lix-2.95.2/share`
 - nixpkgs: `/nix/store/hhfnpma32czw4h3bqpag8dciax0bcmar-source`
```


### Notify maintainers


@linsui 
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/563818
