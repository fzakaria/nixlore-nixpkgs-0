From: "shaaanuu" <shaaanuu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: flutter: flutter_tester not executable in flutter 3.41.6 (nixos-unstable)
Date: Sat, 25 Apr 2026 03:55:47 +0000
Message-ID: <513259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/513259
X-GitHub-Login: shaaanuu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

Running `flutter test` fails because the `flutter_tester` binary inside the Flutter engine artifacts is not executable.

Error:

Found candidates, but lacked sufficient permissions to execute:
/nix/store/...-flutter-3.41.6/bin/cache/artifacts/engine/linux-x64/flutter_tester

This prevents running any Flutter tests.

### Steps to reproduce

1. Install flutter from nixpkgs (nixos-unstable)
2. Create or open a Flutter project
3. Run:

   `flutter test`

4. The command fails because `flutter_tester` is not executable.

output:
```shell              
00:05 +0 -1: loading /home/USER/projects/PROJECT/test/widget_test.dart [E]                                                
  Failed to load "/home/USER/projects/PROJECT/test/widget_test.dart":
  Found candidates, but lacked sufficient permissions to execute "/nix/store/yr51bfwcxci2az4p5j916bpbzg0xp1ab-flutter-3.41.6/bin/cache/artifacts/engine/linux-x64/flutter_tester".
    Command: /nix/store/yr51bfwcxci2az4p5j916bpbzg0xp1ab-flutter-3.41.6/bin/cache/artifacts/engine/linux-x64/flutter_tester 

To run this test again: /nix/store/7fmgjz7drq3kbggh7drkqzwppcd7l1mm-dart-3.11.4/bin/dart test /home/USER/projects/PROJECT/test/widget_test.dart -p vm --plain-name 'loading /home/USER/projects/PROJECT/test/widget_test.dart'
00:10 +0 -2: loading /home/USER/projects/PROJECT/test/bloc/file/file_bloc_test.dart [E]                                   
  Failed to load "/home/USER/projects/PROJECT/test/bloc/file/file_bloc_test.dart":
  Found candidates, but lacked sufficient permissions to execute "/nix/store/yr51bfwcxci2az4p5j916bpbzg0xp1ab-flutter-3.41.6/bin/cache/artifacts/engine/linux-x64/flutter_tester".
    Command: /nix/store/yr51bfwcxci2az4p5j916bpbzg0xp1ab-flutter-3.41.6/bin/cache/artifacts/engine/linux-x64/flutter_tester 

To run this test again: /nix/store/7fmgjz7drq3kbggh7drkqzwppcd7l1mm-dart-3.11.4/bin/dart test /home/USER/projects/PROJECT/test/bloc/file/file_bloc_test.dart -p vm --plain-name 'loading /home/USER/projects/PROJECT/test/bloc/file/file_bloc_test.dart'
00:10 +0 -2: Some tests failed. 
```

### Expected behaviour

`flutter test` should run normally and execute widget/unit tests.

### Screenshots

_No response_

### Relevant log output

```console
flutter --version
Flutter 3.41.6 • channel stable • https://github.com/flutter/flutter.git
Framework • revision nixpkgs000 (unknown) • 1970-01-01 00:00:00
Engine • revision 425cfb54d0 (unknown)
Tools • Dart 3.11.4 • DevTools 2.54.2

---

flutter test                      
00:05 +0 -1: loading /home/USER/projects/PROJECT/test/widget_test.dart [E]                                                
  Failed to load "/home/USER/projects/PROJECT/test/widget_test.dart":
  Found candidates, but lacked sufficient permissions to execute "/nix/store/yr51bfwcxci2az4p5j916bpbzg0xp1ab-flutter-3.41.6/bin/cache/artifacts/engine/linux-x64/flutter_tester".
    Command: /nix/store/yr51bfwcxci2az4p5j916bpbzg0xp1ab-flutter-3.41.6/bin/cache/artifacts/engine/linux-x64/flutter_tester 

To run this test again: /nix/store/7fmgjz7drq3kbggh7drkqzwppcd7l1mm-dart-3.11.4/bin/dart test /home/USER/projects/PROJECT/test/widget_test.dart -p vm --plain-name 'loading /home/USER/projects/PROJECT/test/widget_test.dart'
00:10 +0 -2: loading /home/USER/projects/PROJECT/test/bloc/file/file_bloc_test.dart [E]                                   
  Failed to load "/home/USER/projects/PROJECT/test/bloc/file/file_bloc_test.dart":
  Found candidates, but lacked sufficient permissions to execute "/nix/store/yr51bfwcxci2az4p5j916bpbzg0xp1ab-flutter-3.41.6/bin/cache/artifacts/engine/linux-x64/flutter_tester".
    Command: /nix/store/yr51bfwcxci2az4p5j916bpbzg0xp1ab-flutter-3.41.6/bin/cache/artifacts/engine/linux-x64/flutter_tester 

To run this test again: /nix/store/7fmgjz7drq3kbggh7drkqzwppcd7l1mm-dart-3.11.4/bin/dart test /home/USER/projects/PROJECT/test/bloc/file/file_bloc_test.dart -p vm --plain-name 'loading /home/USER/projects/PROJECT/test/bloc/file/file_bloc_test.dart'
00:10 +0 -2: Some tests failed.
```

### Additional context

The flutter_tester binary in the nix store appears to lack the executable bit.

Path:
 /nix/store/...-flutter-3.41.6/bin/cache/artifacts/engine/linux-x64/flutter_tester

Flutter installed via nixpkgs.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.0.0, NixOS, 25.11 (Xantusia), 25.11.20260417.c7f4703`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.4`
 - nixpkgs: `/nix/store/13jdzchbq0a7nak0v1nb9wrrirmlmqsk-nixpkgs/nixpkgs`

### Notify maintainers

@ericdallo @RossComputerGuy @FlafyDev @hacker1024  @mkg20001 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/513259
