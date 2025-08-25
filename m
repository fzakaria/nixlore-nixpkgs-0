From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: flutter335.buildFlutterApplication: Cannot find plugins
Date: Mon, 25 Aug 2025 03:02:37 +0000
Message-ID: <436654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/436654
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

When using `flutter335.buildFlutterApplication` to package an application, it cannot find plugins when building (build logs do not contain lines like `Found plugin some_plugin at /some/path/`, and the resultant executable raises `MissingPluginException` when calling methods from plugins). However, `flutter332.buildFlutterApplication` does not have the same bug.

One can also reproduce this bug in the developemnt environment of a Flutter application (probably reproducible outside NixOS) by deleting `.dart_tool/package_graph.json` and setting `generator` to anything other than `"pub"` in `.dart_tool/package_config.json`.

### Steps to reproduce

```nix
{
  lib,
  fetchFromGitHub,
  flutter335,
  flutter332,
} :

let
  version = "0.1.0";
  flutter = flutter335; # change to flutter332 to fix the bug

  src = fetchFromGitHub {
    owner = "UlyssesZh";
    repo = "flutter-plugin-example";
    tag = "v${version}";
    hash = "sha256-HfuouboOntSFHDKjOVfBIESgqwboS4iTezsd+EuEkOI=";
  };
in
flutter.buildFlutterApplication {
  pname = "flutter-plugin-example";
  inherit version src;

  autoPubspecLock = src + "/pubspec.lock";

  meta = {
    license = lib.licenses.wtfpl;
    platforms = lib.platforms.linux;
    mainProgram = "flutter-plugin-example";
  };
}
```

### Expected behaviour

Find plugins as usual.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

I suspect the problem lies in this [patch](https://github.com/NixOS/nixpkgs/blob/434576cbd5f669de9ccbf4472743a8ba90049484/pkgs/development/compilers/flutter/versions/3_35/patches/avoid-crash-on-missing-package-graph-json.patch).

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.102, NixOS, 25.05 (Warbler), 25.05.806427.32a4e8794210`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"nixos-25.05"`
 - nixpkgs: `/nix/store/mr7sbnr7w5250wb2q5m5aw2a0irk2sw0-nixos-25.05/nixos`

### Notify maintainers

@ericdallo @mkg20001 @RossComputerGuy @FlafyDev @hacker1024

Also C.C. @qzylinra as the author of #432951.

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/436654
