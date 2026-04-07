From: "limwa" <limwa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: flutter335: `flutter create ...` crashes with an error
Date: Tue, 07 Apr 2026 19:33:25 +0000
Message-ID: <507700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/507700
X-GitHub-Login: limwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

When creating a new flutter project, the flutter CLI crashes shortly after fetching dependencies.

### Steps to reproduce

1. `nix run github:NixOS/nixpkgs#flutter335 -- create my_project`
3. Error

### Expected behaviour

I expected a project to be created successfully, with no errors.

### Screenshots

_No response_

### Relevant log output
```console
Creating project my_project...
Resolving dependencies in `my_project`...
Downloading packages...
Got dependencies in `my_project`.

Crash report sender itself crashed: TlsException: Failed to find root cert file (OS Error)
#0      _SecurityContext._trustBuiltinRoots (dart:io-patch/secure_socket_patch.dart:300:37)
#1      new _SecurityContext (dart:io-patch/secure_socket_patch.dart:224:7)
#2      _SecurityContext.defaultContext (dart:io-patch/secure_socket_patch.dart:247:49)
#3      _SecurityContext.defaultContext (dart:io-patch/secure_socket_patch.dart)
#4      SecurityContext.defaultContext (dart:io-patch/secure_socket_patch.dart:210:29)
#5      _RawSecureSocket.connect (dart:io/secure_socket.dart:624:34)
#6      RawSecureSocket.secure (dart:io/secure_socket.dart:413:29)
#7      RawSecureSocket.startConnect.<anonymous closure>.<anonymous closure> (dart:io/secure_socket.dart:338:16)
#8      _rootRunUnary (dart:async/zone.dart:1538:47)
#9      _CustomZone.runUnary (dart:async/zone.dart:1429:19)
<asynchronous suspension>
#10     SecureSocket.startConnect.<anonymous closure>.<anonymous closure> (dart:io/secure_socket.dart:94:9)
<asynchronous suspension>
#11     _ConnectionTarget.connect.<anonymous closure>.<anonymous closure> (dart:_http/http_impl.dart:2720:11)
<asynchronous suspension>
#12     _HttpClient._openUrl.<anonymous closure> (dart:_http/http_impl.dart:3059:7)
<asynchronous suspension>
#13     IOClient.send (package:http/src/io_client.dart:117:24)
<asynchronous suspension>
#14     CrashReportSender.sendReport (package:flutter_tools/src/reporting/crash_reporting.dart:192:42)
<asynchronous suspension>
#15     _handleToolError.<anonymous closure> (package:flutter_tools/runner.dart:215:9)
<asynchronous suspension>
#16     asyncGuard.<anonymous closure> (package:flutter_tools/src/base/async_guard.dart:108:24)
<asynchronous suspension>


Oops; flutter has exited unexpectedly: "PathNotFoundException: Cannot open file, path = '/nix/store/hr167wy9an3y0j68swsal3rbkki9yjjw-flutter-3.35.7/version' (OS Error: No such file or
directory, errno = 2)".
A crash report has been written to /home/lima/tmp/flutter_02.log
```
### Additional context

Flutter crash report.
Please report a bug at https://github.com/flutter/flutter/issues.

## command

flutter create my_project

## exception

PathNotFoundException: PathNotFoundException: Cannot open file, path = '/nix/store/hr167wy9an3y0j68swsal3rbkki9yjjw-flutter-3.35.7/version' (OS Error: No such file or directory, errno = 2)
```
#0      _File.throwIfError (dart:io/file_impl.dart:783:7)
#1      _File.openSync (dart:io/file_impl.dart:576:5)
#2      _File.readAsBytesSync (dart:io/file_impl.dart:664:18)
#3      _File.readAsStringSync (dart:io/file_impl.dart:719:18)
#4      ForwardingFile.readAsStringSync (package:file/src/forwarding/forwarding_file.dart:99:16)
#5      ErrorHandlingFile.readAsStringSync.<anonymous closure> (package:flutter_tools/src/base/error_handling_io.dart:212:22)
#6      _runSync (package:flutter_tools/src/base/error_handling_io.dart:552:14)
#7      ErrorHandlingFile.readAsStringSync (package:flutter_tools/src/base/error_handling_io.dart:211:12)
#8      _DefaultPub._updateVersionAndPackageConfig (package:flutter_tools/src/dart/pub.dart:682:50)
#9      _DefaultPub.get (package:flutter_tools/src/dart/pub.dart:348:11)
<asynchronous suspension>
#10     CreateCommand.runCommand (package:flutter_tools/src/commands/create.dart:520:7)
<asynchronous suspension>
#11     FlutterCommand.run.<anonymous closure> (package:flutter_tools/src/runner/flutter_command.dart:1581:27)
<asynchronous suspension>
#12     AppContext.run.<anonymous closure> (package:flutter_tools/src/base/context.dart:154:19)
<asynchronous suspension>
#13     CommandRunner.runCommand (package:args/command_runner.dart:212:13)
<asynchronous suspension>
#14     FlutterCommandRunner.runCommand.<anonymous closure> (package:flutter_tools/src/runner/flutter_command_runner.dart:499:9)
<asynchronous suspension>
#15     AppContext.run.<anonymous closure> (package:flutter_tools/src/base/context.dart:154:19)
<asynchronous suspension>
#16     FlutterCommandRunner.runCommand (package:flutter_tools/src/runner/flutter_command_runner.dart:438:5)
<asynchronous suspension>
#17     run.<anonymous closure>.<anonymous closure> (package:flutter_tools/runner.dart:98:11)
<asynchronous suspension>
#18     AppContext.run.<anonymous closure> (package:flutter_tools/src/base/context.dart:154:19)
<asynchronous suspension>
#19     main (package:flutter_tools/executable.dart:101:3)
<asynchronous suspension>
```
## flutter doctor
```
[✓] Flutter (Channel stable, 3.35.7, on NixOS 26.05 (Yarara) 6.19.10, locale en_US.UTF-8) [23ms]
    • Flutter version 3.35.7 on channel stable at /nix/store/hr167wy9an3y0j68swsal3rbkki9yjjw-flutter-3.35.7
    • Upstream repository https://github.com/flutter/flutter.git
    • Framework revision nixpkgs000 (unknown), 1970-01-01 00:00:00
    • Engine revision 035316565a
    • Dart version 3.9.2
    • DevTools version 2.48.0
    • Feature flags: enable-web, enable-linux-desktop, enable-macos-desktop, enable-windows-desktop, enable-android, enable-ios, cli-animations, enable-lldb-debugging

[✗] Android toolchain - develop for Android devices [57ms]
    • Android SDK at /home/lima/Android/Sdk
    • Emulator version unknown
    ✗ cmdline-tools component is missing.
      Try installing or updating Android Studio.
      Alternatively, download the tools from https://developer.android.com/studio#command-line-tools-only and make sure to set the ANDROID_HOME environment variable.
      See https://developer.android.com/studio/command-line for more details.

[✓] Chrome - develop for the web [8ms]
    • Chrome at google-chrome

[✓] Linux toolchain - develop for Linux desktop [173ms]
    • clang version 21.1.8
    • cmake version 4.1.2
    • ninja version 1.13.2
    • pkg-config version 0.29.2
    ! Unable to access driver information using 'eglinfo'.
      It is likely available from your distribution (e.g.: apt install mesa-utils)

[!] Android Studio (not installed) [6ms]
    • Android Studio not found; download from https://developer.android.com/studio/index.html
      (or visit https://flutter.dev/to/linux-android-setup for detailed instructions).

[✓] Connected device (2 available) [213ms]
    • Linux (desktop) • linux  • linux-x64      • NixOS 26.05 (Yarara) 6.19.10
    • Chrome (web)    • chrome • web-javascript • Google Chrome 146.0.7680.177

[☠] Network resources (the doctor check crashed)
    ✗ Due to an error, the doctor check did not complete. If the error message below is not helpful, please let us know about this issue at https://github.com/flutter/flutter/issues.
    ✗ TlsException: Failed to find root cert file (OS Error)
    • #0      _SecurityContext._trustBuiltinRoots (dart:io-patch/secure_socket_patch.dart:300:37)
      #1      new _SecurityContext (dart:io-patch/secure_socket_patch.dart:224:7)
      #2      _SecurityContext.defaultContext (dart:io-patch/secure_socket_patch.dart:247:49)
      #3      _SecurityContext.defaultContext (dart:io-patch/secure_socket_patch.dart)
      #4      SecurityContext.defaultContext (dart:io-patch/secure_socket_patch.dart:210:29)
      #5      _RawSecureSocket.connect (dart:io/secure_socket.dart:624:34)
      #6      RawSecureSocket.secure (dart:io/secure_socket.dart:413:29)
      #7      RawSecureSocket.startConnect.<anonymous closure>.<anonymous closure> (dart:io/secure_socket.dart:338:16)
      #8      _rootRunUnary (dart:async/zone.dart:1538:47)
      #9      _CustomZone.runUnary (dart:async/zone.dart:1429:19)
      <asynchronous suspension>
      #10     SecureSocket.startConnect.<anonymous closure>.<anonymous closure> (dart:io/secure_socket.dart:94:9)
      <asynchronous suspension>
      #11     _ConnectionTarget.connect.<anonymous closure>.<anonymous closure> (dart:_http/http_impl.dart:2720:11)
      <asynchronous suspension>
      #12     _HttpClient._openUrl.<anonymous closure> (dart:_http/http_impl.dart:3059:7)
      <asynchronous suspension>
      #13     HttpHostValidator._checkHostAvailability (package:flutter_tools/src/http_host_validator.dart:53:37)
      <asynchronous suspension>
      #14     Future.wait.<anonymous closure> (dart:async/future.dart:525:21)
      <asynchronous suspension>
      #15     HttpHostValidator.validateImpl (package:flutter_tools/src/http_host_validator.dart:126:7)
      <asynchronous suspension>
      #16     DoctorValidator.validate (package:flutter_tools/src/doctor_validator.dart:58:37)
      <asynchronous suspension>
      #17     Future.any.onValue (dart:async/future.dart:616:5)
      <asynchronous suspension>


! Doctor found issues in 3 categories.
```
### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.19.10, NixOS, 26.05 (Yarara), 26.05.20260402.09a1308`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.95.1
System type: x86_64-linux
Additional system types: aarch64-linux, i686-linux, riscv64-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/lima/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/lima/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/lima/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/lima/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/lima/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf:/nix/store/m7ii992sh4sw698nna6hmhk4fc9k5k7s-gnome-settings-daemon-49.1/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/8ywqcanm1ggrrzl2fx22j6zd6gdl9x2w-lix-2.95.1/share`
 - channels(root): `"home-manager, nixos, nixos-hardware"`
 - nixpkgs: `/run/current-system/nixpkgs`

### Notify maintainers

@ericdallo @RossComputerGuy @FlafyDev @hacker1024 @mkg20001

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
GitHub: https://github.com/NixOS/nixpkgs/issues/507700
