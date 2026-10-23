From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unreproducible Package: perl5Packages.InlineJava
Date: Fri, 23 Oct 2026 13:37:55 +0000
Message-ID: <577871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/577871
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs Revision

a45e24362e7dbd3911d5eefb90586ade3fb1e7ef

### Introduction

Building **PACKAGENAME** multiple times does not yield bit-by-bit identical
results, complicating the detection of Continuous Integration (CI) breaches. For
more information on this issue, visit [reproducible-builds.org](https://reproducible-builds.org/).

Fixing bit-by-bit reproducibility also has additional advantages, such as
avoiding hard-to-reproduce bugs, making content-addressed storage more effective
and reducing rebuilds in such systems.

### Steps to reproduce

### 1. Build the package

This step will build the package. Specific arguments are passed to the command
to keep the build artifacts so we can compare them in case of differences.

Execute the following command:
```
nix-build '<nixpkgs>' -A perl5Packages.InlineJava && nix-build '<nixpkgs>' -A perl5Packages.InlineJava --check --keep-failed
```
Or using the new command line style:
```
nix build nixpkgs#perl5Packages.InlineJava && nix build nixpkgs#perl5Packages.InlineJava --rebuild --keep-failed
```
### 2. Compare the build artifacts

If the previous command completes successfully, no differences were found and
there's nothing to do, builds are reproducible.
If it terminates with the error message `error: derivation '<X>' may not be
deterministic: output '<Y>' differs from '<Z>'`, use `diffoscope` to investigate
the discrepancies between the two build outputs. You may need to add the
`--exclude-directory-metadata recursive` option to ignore files and directories
metadata (*e.g. timestamp*) differences.
```
nix run nixpkgs#diffoscopeMinimal -- --exclude-directory-metadata recursive <Y> <Z>
```
### 3. Examine the build log

To examine the build log, use:
```
nix-store --read-log $(nix-instantiate '<nixpkgs>' -A perl5Packages.InlineJava)
```
Or with the new command line style:
```
nix log $(nix path-info --derivation nixpkgs#perl5Packages.InlineJava)
```
### Diffoscope log
```console
│ │ │ │ │ │ │ │   --- /nix/store/fwzdrlh09a30yphyf1nkk5q525ri6r1x-perl5.42.3-Inline-Java-0.67/lib/perl5/site_perl/5.42.3/x86_64-linux-thread-multi/Inline/Java/default_j2sdk.pl
│ │ │ │ │ │ │ ├── +++ /nix/store/fwzdrlh09a30yphyf1nkk5q525ri6r1x-perl5.42.3-Inline-Java-0.67.check/lib/perl5/site_perl/5.42.3/x86_64-linux-thread-multi/Inline/Java/default_j2sdk.pl
│ │ │ │ │ │ │ │ @@ -8,14 +8,14 @@
│ │ │ │ │ │ │ │  	return '/nix/store/qhn1igd6xk48bixyr90r48mrczkffq3b-openjdk-8u504-b01' ;
│ │ │ │ │ │ │ │  }
│ │ │ │ │ │ │ │  1 ;
│ │ │ │ │ │ │ │  sub Inline::Java::get_default_j2sdk_so_dirs {
│ │ │ │ │ │ │ │  	return (
│ │ │ │ │ │ │ │  		'/nix/store/qhn1igd6xk48bixyr90r48mrczkffq3b-openjdk-8u504-b01/jre/lib/amd64',
│ │ │ │ │ │ │ │  		'/nix/store/qhn1igd6xk48bixyr90r48mrczkffq3b-openjdk-8u504-b01/jre/lib/amd64/jli',
│ │ │ │ │ │ │ │ +		'/nix/store/qhn1igd6xk48bixyr90r48mrczkffq3b-openjdk-8u504-b01/jre/lib/amd64/server',
│ │ │ │ │ │ │ │  		'/nix/store/qhn1igd6xk48bixyr90r48mrczkffq3b-openjdk-8u504-b01/lib/openjdk/jre/lib/amd64',
│ │ │ │ │ │ │ │  		'/nix/store/qhn1igd6xk48bixyr90r48mrczkffq3b-openjdk-8u504-b01/lib/openjdk/jre/lib/amd64/jli',
│ │ │ │ │ │ │ │ -		'/nix/store/qhn1igd6xk48bixyr90r48mrczkffq3b-openjdk-8u504-b01/lib/openjdk/jre/lib/amd64/server',
│ │ │ │ │ │ │ │  	) ;
│ │ │ │ │ │ │ │  }
```
### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is not a [duplicate of any known issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%226.topic%3A+reproducible+builds%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/577871
