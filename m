From: "Multirious" <Multirious@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libvorbis: did not include cmake package configuration
Date: Sat, 01 Aug 2026 16:44:44 +0000
Message-ID: <548129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/548129
X-GitHub-Login: Multirious
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

Expected to find
```
VorbisConfig.cmake
VorbisConfigVersion.cmake
VorbisTargets-release.cmake
VorbisTargets.cmake
```
to use by the cmake find_package command

### Steps to reproduce

1. Install libvorbis
2. Use `find_package(Vorbis)` in a project
3. run cmake

### Expected behaviour

cmake should be creamy

### Screenshots

_No response_

### Relevant log output

```console
CMake Error at extern/CMakeLists.txt:87 (find_package):
  By not providing "FindVorbis.cmake" in CMAKE_MODULE_PATH this project has
  asked CMake to find a package configuration file provided by "Vorbis", but
  CMake did not find one.

  Could not find a package configuration file provided by "Vorbis" with any
  of the following names:

    Vorbis.cps
    vorbis.cps
    VorbisConfig.cmake
    vorbis-config.cmake

  Add the installation prefix of "Vorbis" to CMAKE_PREFIX_PATH or set
  "Vorbis_DIR" to a directory containing one of the above files.  If "Vorbis"
  provides a separate development package or SDK, be sure it has been
  installed.
```

### Additional context

It appears that just adding `cmake` to `nativeBuildInputs` by overriding seems so solve the issue but may cause additional issue like the doc output may be gone?

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.1.2, NixOS, 26.11 (Zokor), 26.11.20260701.9e92285`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - channels(root): `""`
 - nixpkgs: `/nix/store/7gyywr0gaaqz927fcva9mw4ldxv8lzbr-nixpkgs/nixpkgs`

### Notify maintainers


---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/548129
