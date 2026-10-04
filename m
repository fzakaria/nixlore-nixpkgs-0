From: "yuuhikaze" <yuuhikaze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] structurizr-cli: fix static site export
Date: Sun, 04 Oct 2026 20:25:14 +0000
Message-ID: <570268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570268
X-GitHub-Login: yuuhikaze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`structurizr-cli export -format static` has never worked in Nixpkgs. Every invocation fails:
```console
$ structurizr-cli export -workspace workspace.dsl -format static -output site
 - writing static site to /tmp/site
java.lang.NullPointerException: in is null
	at java.base/java.util.zip.ZipInputStream.<init>(ZipInputStream.java:132)
	at com.structurizr.cli.export.ExportCommand.unzip(ExportCommand.java:215)
	at com.structurizr.cli.export.ExportCommand.run(ExportCommand.java:127)
```
Two independent causes, one commit each.

### Missing `static.zip` resource

`ExportCommand` loads the static site template from the classpath resource `/static.zip`. Upstream's `build.gradle` bundles it:
```groovy
sourceSets.main.resources {
	srcDirs = ['src/main/resources']
	include 'build.properties'
	include 'static.zip'
}
```
but [`.gitignore`](https://github.com/structurizr/cli/blob/v2025.05.28/.gitignore) lists `src/main/resources/static.zip`, so it is never committed — at `v2025.05.28` that directory contains only `build.properties`. Upstream generates it out of band with [`ui.sh`](https://github.com/structurizr/cli/blob/v2025.05.28/ui.sh), which copies 19 named assets from a *sibling* `structurizr/ui` checkout and zips them. Their published release artifact therefore contains the resource, while a from-source build silently emits a jar without it and only fails at runtime.

This is also why the Arch AUR package works: it installs the prebuilt `structurizr-cli.zip` release asset rather than building from source.

The fix rebuilds the archive at build time from a pinned `structurizr/ui`. The revision is chosen **by content, not by date**: I extracted `static.zip` from upstream's released jar and compared `git hash-object` of all 19 files against that tree — 19/19 exact match. The generated archive therefore reproduces the release, 2548740 bytes uncompressed across 22 entries. `mtime`s are normalised to `SOURCE_DATE_EPOCH` (also zip's earliest representable timestamp) so the archive is reproducible.

### Missing graphviz

The DSL's `autoLayout` shells out to graphviz to compute coordinates, which the wrapper omits from `PATH`:
```
java.io.IOException: Cannot run program "dot": error=2, No such file or directory
```
The AUR package lists graphviz under `optdepends` for exactly this reason. Since static export needs precomputed coordinates, any real-world workspace using `autoLayout` hits this immediately after the first fix. Happy to make it optional instead if maintainers prefer.

### Regression test

`versionCheckHook` passes with the template missing — which is how this shipped unnoticed — so `passthru.tests.static-export` runs a real static export and asserts the emitted site. Its DSL uses `autoLayout`, so it covers both fixes.

Independent of, and non-conflicting with, #569902 on the same package.

cc maintainer @mhemeryck

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

### Scope of my testing, precisely

I built this change on x86_64-linux and exercised the result: `static.zip` present in the jar with the asset set above, `export -format static` producing a complete 21-file site, and a real 14-system / 10-view workspace exporting with `autoLayout` coordinates on all 8 layout-bearing views. `mermaid`, `plantuml`, `json`, `dot` and `d2` continue to work.

To be exact about what I did *not* do: the build I exercised applied these changes via an override with graphviz added to the wrapper `PATH` rather than literally this branch's commits, and I ran the `passthru` test's script by hand rather than as a derivation. I ran out of machine headroom to build this branch end to end, so please let CI / `nixpkgs-review` confirm the exact tree before merge.

## Automation disclosure

Per the [automation/AI policy], disclosed separately for this summary as well as in each commit: this change and this summary were produced with assistance from Claude Code (model `claude-opus-5`). The diagnosis, the content-matched `ui` pin, and the results above were reviewed and reproduced by me on x86_64-linux.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage
[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/570268
base-commit: d3dd570fea997c575b6319105a0d9c80753c8b60
