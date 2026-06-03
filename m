From: "MarkRijckenberg" <MarkRijckenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opendataloader-pdf: Update mvnHash
Date: Wed, 03 Jun 2026 08:47:56 +0000
Message-ID: <523611.c4610604378@nixpkgs.nixlore.dev>
In-Reply-To: <523611@nixpkgs.nixlore.dev>
References: <523611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523611#issuecomment-4610604378
X-GitHub-Login: MarkRijckenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What should we do ? It's the first time I see this in `nixpkgs`, what would you suggest ?

I asked GPT 5.5 Think and got this answer.....
```
## Short answer

Yes — this **very likely is a Maven dependency reproducibility issue**, not a Nix hash bug.

For `maven.buildMavenPackage`, the `mvnHash` / Maven-deps hash is the hash of the **entire fetched Maven dependency repository**, not just the final application artifact. Nixpkgs documents this directly: `mvnHash` is “a hash of all of the Maven dependencies.” [\[github.com\]](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/maven.section.md)

So if the same derivation `maven-deps-opendataloader-pdf` sometimes produces two different hashes, it means the Maven dependency-fetch phase is producing **different file contents** between runs. The most plausible causes here are:

1. **Maven metadata files are changing** during dependency resolution.
2. **A repository with snapshots/dynamic metadata is involved**.
3. **Maven plugins or dependency versions are not fully pinned**, causing Maven to resolve slightly different things depending on repository state.
4. Less likely, but possible: a remote Maven repository replaced or republished an artifact.

I could not retrieve the PR page contents directly through the browsing tool — GitHub returned no page content for the PR URL/API/diff attempts — so I cannot quote the PR comments themselves. But based on the package, Maven/Nix behavior, and OpenDataLoader’s Maven setup, the reproducibility explanation is fairly strong.

***

## Why this can happen with `maven-deps-opendataloader-pdf`

`opendataloader-pdf` is a Java/Maven project; upstream publishes artifacts such as `org.opendataloader:opendataloader-pdf-core`, and Maven Central shows many rapidly released versions including `2.2.1`, `2.4.x`, etc. [\[mvnrepository.com\]](https://mvnrepository.com/artifact/org.opendataloader/opendataloader-pdf-core), [\[central.sonatype.com\]](https://central.sonatype.com/artifact/org.opendataloader/opendataloader-pdf-core/2.4.7)

The Nix package shown by MyNixOS is `opendataloader-pdf` version `2.2.1`. [\[mynixos.com\]](https://mynixos.com/nixpkgs/package/opendataloader-pdf)

In Nixpkgs, Maven packages are typically handled by `maven.buildMavenPackage`, where Maven dependencies are fetched in a fixed-output derivation. That fixed-output derivation is exactly the thing named like:

```text
maven-deps-opendataloader-pdf
```

The important point: the hash covers the **downloaded Maven repository tree**. If Maven writes different files into that local repo, the Nix hash changes. [\[github.com\]](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/maven.section.md)

***

## The red flag: snapshot-enabled / non-central Maven repository

OpenDataLoader’s own Java quick-start documentation shows this repository configuration:

```xml
<repository>
  <snapshots>
    <enabled>true</enabled>
  </snapshots>
  <id>vera-dev</id>
  <name>Vera development</name>
  <url>https://artifactory.openpreservation.org/artifactory/vera-dev</url>
</repository>
```

 [\[opendataloader.org\]](https://www.opendataloader.org/docs/quick-start-java)

That is a major reproducibility smell for Nix packaging.

Even if the project itself uses release-looking versions, a snapshot-enabled repository can cause Maven to download metadata such as:

```text
maven-metadata.xml
maven-metadata-*.xml
*.lastUpdated
resolver-status.properties
_remote.repositories
```

Some of these files may contain timestamps, repository IDs, last-updated values, or changing “latest/release” metadata. If those files survive into the fixed-output Maven dependency store, the recursive Nix hash can differ between builds.

This aligns with the general Maven/Nix packaging caveat: Nix Maven builds often need to delete ephemeral Maven files, because local Maven repository contents can otherwise change between runs. One common Nix Maven packaging pattern explicitly removes files such as `.lastUpdated`, `resolver-status.properties`, and `_remote.repositories` because they can make the output unstable. [\[fzakaria.com\]](https://fzakaria.com/2020/07/20/packaging-a-maven-application-with-nix)

***

## Another likely cause: unpinned Maven plugins

Nixpkgs’ Maven documentation specifically warns that Maven defines default versions for core plugins, and if a project does not override those versions, a Maven upgrade can change the plugins used and therefore change the derivation/hash. [\[ryantm.github.io\]](https://ryantm.github.io/nixpkgs/languages-frameworks/maven/)

That means `maven-deps-opendataloader-pdf` can change if the build depends on implicit plugin versions such as:

```text
maven-compiler-plugin
maven-jar-plugin
maven-surefire-plugin
maven-resources-plugin
maven-install-plugin
```

Nixpkgs recommends explicitly defining versions for all Maven plugins to avoid this class of hash churn. [\[ryantm.github.io\]](https://ryantm.github.io/nixpkgs/languages-frameworks/maven/)

This is separate from runtime reproducibility. Upstream may describe OpenDataLoader’s PDF extraction mode as deterministic, but that does not imply its Maven dependency-fetch phase is bit-reproducible inside a Nix fixed-output derivation.

***

## What I would check first

If you still have both produced store paths, compare them directly:

```bash
diffoscope /nix/store/...-maven-deps-opendataloader-pdf \
           /nix/store/...-maven-deps-opendataloader-pdf
```

If you do not have both, rebuild while keeping failed outputs:

```bash
nix-build -A opendataloader-pdf --check --keep-failed
```

or, with flakes:

```bash
nix build .#opendataloader-pdf --rebuild --print-build-logs --keep-failed
```

Then inspect the failed build directory or output candidate for unstable Maven files:

```bash
find /path/to/maven-deps -type f \
  \( -name 'maven-metadata*' \
     -o -name '*.lastUpdated' \
     -o -name 'resolver-status.properties' \
     -o -name '_remote.repositories' \
     -o -name '*.sha1' \
     -o -name '*.md5' \) \
  -print
```

The most useful comparison is usually:

```bash
find old-maven-deps new-maven-deps -type f \
  \( -name 'maven-metadata*' -o -name '*.lastUpdated' -o -name '_remote.repositories' \) \
  -print
```

If the two hashes differ only because of `maven-metadata.xml` or repository bookkeeping files, that confirms the Maven dependency derivation is not cleanly reproducible.

***

## Likely root cause for this package

My best read:

> `maven-deps-opendataloader-pdf` is probably pulling Maven dependency metadata from a repository whose metadata is not stable — very likely related to the OpenDataLoader / veraPDF dependency chain and/or the `vera-dev` snapshot-enabled repository shown in upstream Java instructions.

OpenDataLoader’s published Maven POM depends on several `org.verapdf` artifacts, such as `validation-model`, `wcag-validation`, and `wcag-algorithms`.  The upstream OpenDataLoader Java docs also explicitly mention the `vera-dev` repository with snapshots enabled. [\[central.sonatype.com\]](https://central.sonatype.com/artifact/org.opendataloader/opendataloader-pdf-core/2.4.7) [\[opendataloader.org\]](https://www.opendataloader.org/docs/quick-start-java)

That combination is exactly the kind of thing that can make a Maven dependency closure drift, even when the top-level Nix package version is unchanged.

***

## How I would fix it in nixpkgs

Preferred fixes, in order:

### 1. Avoid the snapshot/dev repository if possible

If all required artifacts are available from Maven Central, patch the POM or Maven settings so the build does **not** use:

```text
https://artifactory.openpreservation.org/artifactory/vera-dev
```

especially not with snapshots enabled.

### 2. Pin every Maven plugin version

Add explicit plugin versions upstream or in a Nix `postPatch`. This is directly recommended by the Nixpkgs Maven docs. [\[ryantm.github.io\]](https://ryantm.github.io/nixpkgs/languages-frameworks/maven/)

### 3. Check for SNAPSHOT or dynamic versions

Search the source tree:

```bash
grep -R "SNAPSHOT\|LATEST\|RELEASE\|\[.*,\|version.range" -n .
```

Any of these in dependencies/plugins are bad for Nix fixed-output dependency fetching.

### 4. Compare and filter unstable Maven metadata

If the only differences are metadata/bookkeeping files, the Maven-deps derivation may need additional cleanup. But I would treat that as a workaround; the cleaner fix is to make Maven resolution fully static.

***

## Bottom line

Yes, there is probably a reproducibility issue around `maven-deps-opendataloader-pdf`.

The likely reason is not that the Java package itself “builds differently” in the normal sense, but that the **Maven dependency-fetch derivation** can produce different repository contents because Maven resolution involves unstable metadata, snapshot-enabled repositories, or unpinned plugin/dependency resolution.

If you paste the two actual hashes and, ideally, the two differing Maven-deps store paths or a `diffoscope` excerpt, I can help narrow it down to the exact file/artifact causing the mismatch.

```
