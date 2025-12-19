From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unreproducible Package: matrix-appservice-discord
Date: Fri, 19 Dec 2025 02:14:37 +0000
Message-ID: <472245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/472245
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs Revision

Unstable (26.05)

### Introduction

Building **matrix-appservice-discord** multiple times does not yield bit-by-bit identical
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
nix-build '<nixpkgs>' -A matrix-appservice-discord && nix-build '<nixpkgs>' -A matrix-appservice-discord --check --keep-failed
```
Or using the new command line style:
```
nix build nixpkgs#matrix-appservice-discord && nix build nixpkgs#matrix-appservice-discord --rebuild --keep-failed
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
nix-store --read-log $(nix-instantiate '<nixpkgs>' -A PACKAGENAME)
```
Or with the new command line style:
```
nix log $(nix path-info --derivation nixpkgs#PACKAGENAME)
```
### Diffoscope log
```console
diffoscope /nix/store/6pmci27g5snja25wlg6rs93cj70jmxap-matrix-appservice-discord-4.0.0 /nix/store/6pmci27g5snja25wlg6rs93cj70jmxap-matrix-appservice-discord-4.0.0.check
--- /nix/store/6pmci27g5snja25wlg6rs93cj70jmxap-matrix-appservice-discord-4.0.0
+++ /nix/store/6pmci27g5snja25wlg6rs93cj70jmxap-matrix-appservice-discord-4.0.0.check
│   --- /nix/store/6pmci27g5snja25wlg6rs93cj70jmxap-matrix-appservice-discord-4.0.0/libexec
├── +++ /nix/store/6pmci27g5snja25wlg6rs93cj70jmxap-matrix-appservice-discord-4.0.0.check/libexec
│ │   --- /nix/store/6pmci27g5snja25wlg6rs93cj70jmxap-matrix-appservice-discord-4.0.0/libexec/matrix-appservice-discord
│ ├── +++ /nix/store/6pmci27g5snja25wlg6rs93cj70jmxap-matrix-appservice-discord-4.0.0.check/libexec/matrix-appservice-discord
│ │ │   --- /nix/store/6pmci27g5snja25wlg6rs93cj70jmxap-matrix-appservice-discord-4.0.0/libexec/matrix-appservice-discord/deps
│ │ ├── +++ /nix/store/6pmci27g5snja25wlg6rs93cj70jmxap-matrix-appservice-discord-4.0.0.check/libexec/matrix-appservice-discord/deps
│ │ │ │   --- /nix/store/6pmci27g5snja25wlg6rs93cj70jmxap-matrix-appservice-discord-4.0.0/libexec/matrix-appservice-discord/deps/matrix-appservice-discord
│ │ │ ├── +++ /nix/store/6pmci27g5snja25wlg6rs93cj70jmxap-matrix-appservice-discord-4.0.0.check/libexec/matrix-appservice-discord/deps/matrix-appservice-discord
│ │ │ │ ├── file list
│ │ │ │ │ @@ -12,15 +12,15 @@
│ │ │ │ │  Dockerfile
│ │ │ │ │  LICENSE
│ │ │ │ │  README.md
│ │ │ │ │  build
│ │ │ │ │  changelog.d
│ │ │ │ │  config
│ │ │ │ │  docs
│ │ │ │ │ -logfile.log.2025-12-01
│ │ │ │ │ +logfile.log.2025-12-19
│ │ │ │ │  matrix-appservice-discord
│ │ │ │ │  node_modules
│ │ │ │ │  package.json
│ │ │ │ │  pyproject.toml
│ │ │ │ │  screenshot.png
│ │ │ │ │  scripts
│ │ │ │ │  src
│ │ │ │ │   --- /nix/store/6pmci27g5snja25wlg6rs93cj70jmxap-matrix-appservice-discord-4.0.0/libexec/matrix-appservice-discord/deps/matrix-appservice-discord/.37ec5faa293b715c445fafaae07781261dc2f969-audit.json
│ │ │ │ ├── +++ /nix/store/6pmci27g5snja25wlg6rs93cj70jmxap-matrix-appservice-discord-4.0.0.check/libexec/matrix-appservice-discord/deps/matrix-appservice-discord/.37ec5faa293b715c445fafaae07781261dc2f969-audit.json
│ │ │ │ │ ├── Pretty-printed
│ │ │ │ │ │┄ Similarity: 0.9375%
│ │ │ │ │ │┄ Differences: {"'files'": "{0: {'date': 1766110047409, 'name': 'logfile.log.2025-12-19', 'hash': "
│ │ │ │ │ │┄             "'aad0dd7430463339eb5a73ef24933517a6426d6350fa75cb9671cff9c38d3929'}}"}
│ │ │ │ │ │ @@ -1,14 +1,14 @@
│ │ │ │ │ │  {
│ │ │ │ │ │      "auditLog": ".37ec5faa293b715c445fafaae07781261dc2f969-audit.json",
│ │ │ │ │ │      "files": [
│ │ │ │ │ │          {
│ │ │ │ │ │ -            "date": 1764550922219,
│ │ │ │ │ │ -            "hash": "5ff8dd58f5a51d1637316e5c8143a1782fde9a5b663d4ac397a435fc5ad366bb",
│ │ │ │ │ │ -            "name": "logfile.log.2025-12-01"
│ │ │ │ │ │ +            "date": 1766110047409,
│ │ │ │ │ │ +            "hash": "aad0dd7430463339eb5a73ef24933517a6426d6350fa75cb9671cff9c38d3929",
│ │ │ │ │ │ +            "name": "logfile.log.2025-12-19"
│ │ │ │ │ │          }
│ │ │ │ │ │      ],
│ │ │ │ │ │      "hashType": "sha256",
│ │ │ │ │ │      "keep": {
│ │ │ │ │ │          "amount": 14,
│ │ │ │ │ │          "days": true
│ │ │ │ │ │      }
│ │ │ │ │   --- /nix/store/6pmci27g5snja25wlg6rs93cj70jmxap-matrix-appservice-discord-4.0.0/libexec/matrix-appservice-discord/deps/matrix-appservice-discord/.d7c3ffb48f8d3b8fbc179b9fa04fc22561131634-audit.json
│ │ │ │ ├── +++ /nix/store/6pmci27g5snja25wlg6rs93cj70jmxap-matrix-appservice-discord-4.0.0.check/libexec/matrix-appservice-discord/deps/matrix-appservice-discord/.d7c3ffb48f8d3b8fbc179b9fa04fc22561131634-audit.json
│ │ │ │ │ ├── Pretty-printed
│ │ │ │ │ │┄ Similarity: 0.9375%
│ │ │ │ │ │┄ Differences: {"'files'": "{0: {'date': 1766110047403, 'name': 'logfile.log.2025-12-19', 'hash': "
│ │ │ │ │ │┄             "'3a0b62cbda76f5b1c95ffc50a4e7b23086d6153001b60109cb7bbdc31b13b996'}}"}
│ │ │ │ │ │ @@ -1,14 +1,14 @@
│ │ │ │ │ │  {
│ │ │ │ │ │      "auditLog": ".d7c3ffb48f8d3b8fbc179b9fa04fc22561131634-audit.json",
│ │ │ │ │ │      "files": [
│ │ │ │ │ │          {
│ │ │ │ │ │ -            "date": 1764550922214,
│ │ │ │ │ │ -            "hash": "aad39cf5c3b638f63b9d7833d14c4375e7a4faeb375bb7bf964e50a3bd9b6af9",
│ │ │ │ │ │ -            "name": "logfile.log.2025-12-01"
│ │ │ │ │ │ +            "date": 1766110047403,
│ │ │ │ │ │ +            "hash": "3a0b62cbda76f5b1c95ffc50a4e7b23086d6153001b60109cb7bbdc31b13b996",
│ │ │ │ │ │ +            "name": "logfile.log.2025-12-19"
│ │ │ │ │ │          }
│ │ │ │ │ │      ],
│ │ │ │ │ │      "hashType": "sha256",
│ │ │ │ │ │      "keep": {
│ │ │ │ │ │          "amount": 14,
│ │ │ │ │ │          "days": true
│ │ │ │ │ │      }
```
### Notify maintainers

@pacien

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is not a [duplicate of any known issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%226.topic%3A+reproducible+builds%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/472245
