From: "adrianf0" <adrianf0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cpm-cmake: cmake doen't find CPM
Date: Wed, 14 Jan 2026 17:40:47 +0000
Message-ID: <480099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/480099
X-GitHub-Login: adrianf0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

Despite including both *cmake* and *cpm-cmake* in mkShell's buildInputs, CMake fails to locate CPM.cmake module.

### Steps to reproduce

Call:
```
$ nix-shell -p cmake -p cpm-cmake
```
Then in the shell:
```
$ cat << 'EOF' > CMakeLists.txt
cmake_minimum_required(VERSION 3.14 FATAL_ERROR)

include(cmake/CPM.cmake)

CPMAddPackage("gh:fmtlib/fmt#7.1.3")
EOF

$ cmake -b build
```
### Expected behaviour

CMake configuration fetching the requested package through CPM.

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

this path will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/niqdd7rqnk92r6kmvnmhnvz0r60x10jc-nix-info
copying path '/nix/store/niqdd7rqnk92r6kmvnmhnvz0r60x10jc-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.0-1018-oem, Ubuntu, 24.04.3 LTS (Noble Numbat), nobuild`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.32.4`
 - nixpkgs: `/nix/store/9c4xdyyrn0413jvj2vs8g2za0m3cqw48-nixpkgs/nixpkgs`

### Notify maintainers

@Pandapip1
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/480099
