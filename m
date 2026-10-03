From: "yuuhikaze" <yuuhikaze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] structurizr-cli: set JAVA_HOME in wrapper
Date: Sat, 03 Oct 2026 17:41:02 +0000
Message-ID: <569902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569902
X-GitHub-Login: yuuhikaze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Gradle-generated launcher script shipped by structurizr-cli selects its JVM from `$JAVA_HOME` first, and only falls back to `java` on `PATH` if that variable is unset:

https://github.com/structurizr/cli/blob/v2025.05.28/gradlew#L121-L138

The wrapper only does `--prefix PATH`, so on any system where the user's environment already exports `JAVA_HOME`, the wrapped `jre` is never consulted. Since the package is built against Java 21 (class file version 65), a `JAVA_HOME` pointing at anything older makes it fail outright:

```console
$ echo $JAVA_HOME
/nix/store/vyxzgqjhx1csrcl4p8bcjnl09pi94sxi-openjdk-17.0.20+8

$ structurizr-cli version
Error: LinkageError occurred while loading main class com.structurizr.cli.StructurizrCliApplication
	java.lang.UnsupportedClassVersionError: com/structurizr/cli/StructurizrCliApplication has been compiled by a more recent version of the Java Runtime (class file version 65.0), this version of the Java Runtime only recognizes class file versions up to 61.0
```

A `JAVA_HOME` set to an older JDK is common on systems that also do Android/Gradle work, where `jdk17` is still the usual choice.

Nix builds do not inherit the user's environment, so `versionCheckHook` never sees an ambient `JAVA_HOME` and this does not surface at build time — it only breaks at runtime, for users.

Setting `JAVA_HOME` in the wrapper makes the package independent of the ambient environment. This matches how JVM applications are already wrapped elsewhere in Nixpkgs (`--set JAVA_HOME` appears in ~88 package definitions).

After the change, with the same hostile `JAVA_HOME` still exported:

```console
$ structurizr-cli version
structurizr-cli: 2025.05.28
structurizr-java: 4.1.0
Java: 21.0.12.1/N/A (/nix/store/2cv1b5y6h029cvg07c944pq89fszwbya-openjdk-21.0.12.1+1/lib/openjdk)
OS: Linux 6.18.43 (amd64)

$ structurizr-cli validate -workspace workspace.dsl    # exits 0

$ structurizr-cli export -workspace workspace.dsl -format mermaid -output .
 - exporting with MermaidDiagramExporter
 - writing .../structurizr-SystemContext-001.mmd
 - finished
```

cc maintainer @mhemeryck

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - Built the single affected attribute directly instead; the change only alters this package's wrapper.
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
  - `version`, `validate` and `export -format mermaid` all exercised, with a conflicting `JAVA_HOME` exported.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

## Automation disclosure

Per the [automation/AI policy], disclosed separately for this pull request summary as well as in the commit: this change and this summary were produced with assistance from Claude Code (model `claude-opus-5`). The diagnosis, the one-line change, and the before/after results above were reviewed and reproduced by me on x86_64-linux before submission.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/569902
base-commit: ddd9de6e512699ca27f4956dc74b48618d91c3c9
