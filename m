From: "LamprosPitsillos" <LamprosPitsillos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Missing Documentation: Flutter
Date: Mon, 12 Jan 2026 05:34:15 +0000
Message-ID: <479244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/479244
X-GitHub-Login: LamprosPitsillos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the problem

The Official wiki is not sufficient in starting a new flutter development project. 
Following the official wiki [Flutter - Official NixOS Wiki](https://wiki.nixos.org/wiki/Flutter#Development) i have the following flake , almost identical to the wiki + `pkg-config`

```nix
{
  description = "Flutter 3.13.x";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/23.11";
  };

  outputs =
    { self, nixpkgs }:
    let
      system = "x86_64-linux";
      pkgs = import nixpkgs {
        inherit system;
        config = {
          android_sdk.accept_license = true;
          allowUnfree = true;
        };
      };

      androidSdk = pkgs.androidenv.androidPkgs_9_0.androidsdk;
    in
    {
      devShells.${system}.default = pkgs.mkShell {
        ANDROID_SDK = "${androidSdk}/libexec/android-sdk";

        buildInputs = with pkgs; [
          flutter

          # gtk3.dev
          # graphite2.dev
          pkg-config

          androidSdk
          jdk17
        ];
      };
    };
}


```

The result is that neither `flutter run -d linux ` runs with the following

```
❯ flutter run -d linux
Launching lib/main.dart on Linux in debug mode...
CMake Error in CMakeLists.txt:
  Imported target "PkgConfig::GTK" includes non-existent path

    "/nix/store/l0zdl1j9gc4w9j5b5k725m8fhlvmx7cb-graphite2-1.3.14/include"

  in its INTERFACE_INCLUDE_DIRECTORIES.  Possible reasons include:

  * The path was deleted, renamed, or moved to another location.

  * An install or uninstall procedure did not complete successfully.

  * The installation package was faulty and references files it does not
  provide.



CMake Generate step failed.  Build files cannot be regenerated correctly.
Building Linux application...
Exception: Unable to generate build files

```
`/nix/store/l0zdl1j9gc4w9j5b5k725m8fhlvmx7cb-graphite2-1.3.14/include` is not present in the `out` output of `graphite2` but is present in `dev` 

 neither `flutter build apk ` runs with the following:

```
❯ flutter build apk

Picked up _JAVA_OPTIONS: '-Dawt.useSystemAAFontSettings=lcd -Dswing.aatext=true -Dswing.defaultlaf=com.sun.java.swing.plaf.gtk.GTKLookAndFeel -Dswing.crossplatformlaf=com.sun.java.swing.plaf.gtk.GTKLookAndFeel'

FAILURE: Build failed with an exception.

* Where:
Build file '/home/inferno/dev/PROJECTS/flutter_demo/my_app/android/app/build.gradle' line: 4

* What went wrong:
Error resolving plugin [id: 'dev.flutter.flutter-gradle-plugin', version: '1.0.0']
> A problem occurred configuring project ':gradle'.
   > Could not create service of type OutputFilesRepository using ExecutionGradleServices.createOutputFilesRepository().
      > Failed to create parent directory '/nix/store/akh7ysp7y0adrgy20wvwlx8ma7z7d4s3-flutter-3.13.8-unwrapped/packages/flutter_tools/gradle/.gradle' when creating directory '/nix/store/akh7ysp7y0adrgy20wvwlx8ma7z7d4s3-flutter-3.13.8-unwrapped/packages/flutter_tools/gradle/.gradle/buildOutputCleanup'

* Try:
> Run with --stacktrace option to get the stack trace.
> Run with --info or --debug option to get more log output.
> Run with --scan to get full insights.

* Get more help at https://help.gradle.org

BUILD FAILED in 2s
Running Gradle task 'assembleRelease'...                         2,715ms
Gradle task assembleRelease failed with exit code 1

```

System info:

❯ nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.63, NixOS, 26.05 (Yarara), 26.05.20251228.c0b0e0f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2+1`
 - nixpkgs: `/nix/store/xzl5dhddgjxp2p18h5qpkhvlkp8128j1-source`

On nixpkgs-unstable

Related still open issue : [Documentation: Flutter Flake · Issue #267263 · NixOS/nixpkgs](https://github.com/NixOS/nixpkgs/issues/267263)

### Proposed solution

```markdown
If the fault is on outdated documentation , the documentation to be updated else investigate the errors and fix on the derivation side of things.
```

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


@NixOS/flutter
@mkg20001
@RossComputerGuy
@hacker1024 
@FlafyDev 


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this request is not already implemented in the latest [NixOS](https://nixos.org/manual/nixos/unstable/) or [Nixpkgs](https://nixos.org/manual/nixpkgs/unstable/) manuals.
- [x] I assert that this is not a [duplicate of an existing documentation issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%229.needs%3A+documentation%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/479244
