From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unreproducible Package: flutter.passthru.unwrapped
Date: Sat, 17 Oct 2026 18:35:59 +0000
Message-ID: <575354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/575354
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs Revision

8edc0c72e3a38faf5434e40d1f19431125fe4b30

### Introduction

Building `flutter.passthru.unwrapped` multiple times does not yield bit-by-bit identical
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
nix-build '<nixpkgs>' -A flutter.passthru.unwrapped && nix-build '<nixpkgs>' -A `flutter.passthru.unwrapped` --check --keep-failed
```
Or using the new command line style:
```
nix build nixpkgs#flutter.passthru.unwrapped && nix build nixpkgs#flutter.passthru.unwrapped --rebuild --keep-failed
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
nix-store --read-log $(nix-instantiate '<nixpkgs>' -A flutter.passthru.unwrapped)
```
Or with the new command line style:
```
nix log $(nix path-info --derivation nixpkgs#flutter.passthru.unwrapped)
```
### Diffoscope log
```console
--- /nix/store/vaqda7sg0xc5a66yafvnvm762w3aj904-flutter-3.47.4-unwrapped
+++ /nix/store/vaqda7sg0xc5a66yafvnvm762w3aj904-flutter-3.47.4-unwrapped.check
│   --- /nix/store/vaqda7sg0xc5a66yafvnvm762w3aj904-flutter-3.47.4-unwrapped/share
├── +++ /nix/store/vaqda7sg0xc5a66yafvnvm762w3aj904-flutter-3.47.4-unwrapped.check/share
│ │   --- /nix/store/vaqda7sg0xc5a66yafvnvm762w3aj904-flutter-3.47.4-unwrapped/share/bash-completion
│ ├── +++ /nix/store/vaqda7sg0xc5a66yafvnvm762w3aj904-flutter-3.47.4-unwrapped.check/share/bash-completion
│ │ │   --- /nix/store/vaqda7sg0xc5a66yafvnvm762w3aj904-flutter-3.47.4-unwrapped/share/bash-completion/completions
│ │ ├── +++ /nix/store/vaqda7sg0xc5a66yafvnvm762w3aj904-flutter-3.47.4-unwrapped.check/share/bash-completion/completions
│ │ │ │   --- /nix/store/vaqda7sg0xc5a66yafvnvm762w3aj904-flutter-3.47.4-unwrapped/share/bash-completion/completions/flutter.bash
│ │ │ ├── +++ /nix/store/vaqda7sg0xc5a66yafvnvm762w3aj904-flutter-3.47.4-unwrapped.check/share/bash-completion/completions/flutter.bash
│ │ │ │ @@ -52,9 +52,9 @@
│ │ │ │      IFS="$si"
│ │ │ │    }
│ │ │ │    compctl -K __flutter_completion flutter
│ │ │ │  fi
│ │ │ │  
│ │ │ │  ###-end-flutter-completion-###
│ │ │ │  
│ │ │ │ +## Generated 2026-10-17 18:29:41.463435Z
│ │ │ │ -## Generated 2026-09-23 14:51:04.546716Z
│ │ │ │  ## By /nix/store/vaqda7sg0xc5a66yafvnvm762w3aj904-flutter-3.47.4-unwrapped/bin/cache/flutter_tools.snapshot
│ │   --- /nix/store/vaqda7sg0xc5a66yafvnvm762w3aj904-flutter-3.47.4-unwrapped/share/zsh
│ ├── +++ /nix/store/vaqda7sg0xc5a66yafvnvm762w3aj904-flutter-3.47.4-unwrapped.check/share/zsh
│ │ │   --- /nix/store/vaqda7sg0xc5a66yafvnvm762w3aj904-flutter-3.47.4-unwrapped/share/zsh/site-functions
│ │ ├── +++ /nix/store/vaqda7sg0xc5a66yafvnvm762w3aj904-flutter-3.47.4-unwrapped.check/share/zsh/site-functions
│ │ │ │   --- /nix/store/vaqda7sg0xc5a66yafvnvm762w3aj904-flutter-3.47.4-unwrapped/share/zsh/site-functions/_flutter.bash
│ │ │ ├── +++ /nix/store/vaqda7sg0xc5a66yafvnvm762w3aj904-flutter-3.47.4-unwrapped.check/share/zsh/site-functions/_flutter.bash
│ │ │ │ @@ -52,9 +52,9 @@
│ │ │ │      IFS="$si"
│ │ │ │    }
│ │ │ │    compctl -K __flutter_completion flutter
│ │ │ │  fi
│ │ │ │  
│ │ │ │  ###-end-flutter-completion-###
│ │ │ │  
│ │ │ │ +## Generated 2026-10-17 18:29:41.463435Z
│ │ │ │ -## Generated 2026-09-23 14:51:04.546716Z
│ │ │ │  ## By /nix/store/vaqda7sg0xc5a66yafvnvm762w3aj904-flutter-3.47.4-unwrapped/bin/cache/flutter_tools.snapshot
```
### Notify maintainers

@ericdallo, @RossComputerGuy, @FlafyDev, @hacker1024, @mkg20001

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
GitHub: https://github.com/NixOS/nixpkgs/issues/575354
