From: "mangelats-bee" <mangelats-bee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: flutter: `flutter build apk` fails in a new project
Date: Thu, 16 Jul 2026 07:38:01 +0000
Message-ID: <542493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/542493
X-GitHub-Login: mangelats-bee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

Creating a new project and immediately trying to build it for Android (target `apk`) results an error where Gradle is attempting to modify the nix store.

### Steps to reproduce

1. Create an empty directory
2. Add the `flake.nix` below (and optionally the `flake.lock`) to the directory
3. Navigate to the directory
4. `nix develop`
5. `flutter create --project-name example .`
6. `flutter build apk`

flake.nix
```nix
{
  description = "Flutter development flake";

  inputs = {
    nixpkgs.url = github:NixOS/nixpkgs/nixos-unstable;
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs = {
    self,
    nixpkgs,
    flake-utils,
  }:
    flake-utils.lib.eachDefaultSystem (system: let
      pkgs = import nixpkgs {
        inherit system;
        config = {
          android_sdk.accept_license = true;
          allowUnfree = true;
        };
      };

      android-env = pkgs.androidenv.override {licenseAccepted = true;};
      android-composite = android-env.composeAndroidPackages {
        includeNDK = true;
        buildToolsVersions = [
          "35.0.0"
        ];

        includeEmulator = true;
        includeSystemImages = true;
        includeSources = true;
      };
      sdk = android-composite.androidsdk;

      sdk-path = "${sdk}/libexec/android-sdk";
    in {
      devShells = rec {
        default = flutter;
        flutter = pkgs.mkShellNoCC {
          name = "flutter-dev";

          packages = [
            pkgs.jdk17
            pkgs.flutter
            pkgs.pkg-config
            sdk
          ];

          ANDROID_HOME = sdk-path;
          ANDROID_SDK_ROOT = "${sdk-path}"; # Deprecated but doesn't hurt
          ANDROID_NDK_ROOT = "${sdk-path}/ndk-bundle";
          GRADLE_OPTS = "-Dorg.gradle.project.android.aapt2FromMavenOverride=${sdk-path}/build-tools/35.0.0/aapt2";

          shellHook = ''
            export PATH=$PATH:${sdk-path}/platform-tools
          '';
        };
      };
    });
}
```
flake.lock
```json
{
  "nodes": {
    "flake-utils": {
      "inputs": {
        "systems": "systems"
      },
      "locked": {
        "lastModified": 1731533236,
        "narHash": "sha256-l0KFg5HjrsfsO/JpG+r7fRrqm12kzFHyUHqHCVpMMbI=",
        "owner": "numtide",
        "repo": "flake-utils",
        "rev": "11707dc2f618dd54ca8739b309ec4fc024de578b",
        "type": "github"
      },
      "original": {
        "owner": "numtide",
        "repo": "flake-utils",
        "type": "github"
      }
    },
    "nixpkgs": {
      "locked": {
        "lastModified": 1784007870,
        "narHash": "sha256-djcLt/JJphyNt4eDY9XTly+/WbCK5lqWq9lSgCmJkkQ=",
        "owner": "NixOS",
        "repo": "nixpkgs",
        "rev": "18b9261cb3294b6d2a06d03f96872827b8fe2698",
        "type": "github"
      },
      "original": {
        "owner": "NixOS",
        "ref": "nixos-unstable",
        "repo": "nixpkgs",
        "type": "github"
      }
    },
    "root": {
      "inputs": {
        "flake-utils": "flake-utils",
        "nixpkgs": "nixpkgs"
      }
    },
    "systems": {
      "locked": {
        "lastModified": 1681028828,
        "narHash": "sha256-Vy1rq5AaRuLzOxct8nz4T6wlgyUR7zLU309k9mBC768=",
        "owner": "nix-systems",
        "repo": "default",
        "rev": "da67096a3b9bf56a91d16901293e51ba5b49a27e",
        "type": "github"
      },
      "original": {
        "owner": "nix-systems",
        "repo": "default",
        "type": "github"
      }
    }
  },
  "root": "root",
  "version": 7
}
```
### Expected behaviour

Be able to build for android.

### Screenshots

_No response_

### Relevant log output
```console
FAILURE: Build failed with an exception.

* Where:
Settings file '/home/mangelats/dev/prototypes/flutter-project/android/settings.gradle.kts' line: 20

* What went wrong:
Error resolving plugin [id: 'dev.flutter.flutter-plugin-loader', version: '1.0.0']
> Configuring project with invalid directory
    Configuring project ':' without an existing directory is not allowed. The configured projectDirectory '/nix/store/lhn53l4cvljh182xyapbhisvifsjd0qc-flutter-wrapped-3.44.4-sdk-links/packages/flutter_tools/gradle' does not exist, can't be written to or is not a directory.

* Try:
> Make sure the project directory exists and is writable.
> Run with --scan to generate a Build Scan (Powered by Develocity).

BUILD FAILED in 670ms
Running Gradle task 'assembleRelease'...                           807ms
Gradle task assembleRelease failed with exit code 1
```
### Additional context

It seems to me that this is part of the changes in the flutter build pipeline they are doing, so it may be possible for old projects to continue to work just fine but I have none to check with.

Stable (26.05) also fails this same steps but with a completely different error.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.38, NixOS, 26.11 (Zokor), 26.11.20260714.18b9261`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/klbzxibpzfh6qqvn78axh0373zl4kkrh-source`

### Notify maintainers

@ericdallo @RossComputerGuy @FlafyDev @hacker1024 @mkg20001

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
GitHub: https://github.com/NixOS/nixpkgs/issues/542493
