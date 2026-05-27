From: "ezozbek36" <ezozbek36@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: flutter: missing flutter.js in web SDK cache causes PathNotFoundException during flutter run -d chrome
Date: Wed, 27 May 2026 13:28:27 +0000
Message-ID: <524846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/524846
X-GitHub-Login: ezozbek36
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description
When attempting to run a Flutter web project using `flutter run -d chrome` inside a Nix devshell on NixOS, the process crashes with a `PathNotFoundException`.

## Command
```sh
flutter run -d chrome
```
## Steps to Reproduce
1. Enter a Nix devshell using the configuration provided below.
2. Run `flutter run -d chrome`.
3. The process crashes immediately with a `PathNotFoundException`.
```nix
pkgs.mkShell {
  packages = with pkgs; [flutter341];

  env = {
    CHROME_EXECUTABLE = pkgs.lib.getExe pkgs.ungoogled-chromium;
  };

  shellHook = ''
    export FLUTTER_ROOT=$(dirname $(dirname $(which flutter)))
  '';
}
```
## Exception

PathNotFoundException: Cannot open file, path = '/nix/store/g1bxq40662alqpizk0xiarmyb84aw8nf-flutter-wrapped-3.41.9-sdk-links/bin/cache/flutter_web_sdk/flutter_js/flutter.js' (OS Error: No such file or directory, errno = 2)
```
#0      _File.throwIfError (dart:io/file_impl.dart:779:7)
#1      _File.openSync (dart:io/file_impl.dart:572:5)
#2      _File.readAsBytesSync (dart:io/file_impl.dart:660:18)
#3      ForwardingFile.readAsBytesSync (package:file/src/forwarding/forwarding_file.dart:91:43)
#4      ForwardingFile.readAsBytesSync (package:file/src/forwarding/forwarding_file.dart:91:43)
#5      WebDevFS.update (package:flutter_tools/src/isolated/devfs_web.dart:296:57)
#6      ResidentWebRunner._updateDevFS (package:flutter_tools/src/isolated/resident_web_runner.dart:801:63)
<asynchronous suspension>
#7      ResidentWebRunner.run.<anonymous closure> (package:flutter_tools/src/isolated/resident_web_runner.dart:334:41)
<asynchronous suspension>
#8      asyncGuard.<anonymous closure> (package:flutter_tools/src/base/async_guard.dart:108:24)
<asynchronous suspension>
```
```console
[32m[✓][39m Flutter (Channel stable, 3.41.9, on NixOS 26.05 (Yarara) 6.18.32-cachyos-lto, locale en_US.UTF-8) [23ms]
    [32m•[39m Flutter version 3.41.9 on channel stable at /nix/store/g1bxq40662alqpizk0xiarmyb84aw8nf-flutter-wrapped-3.41.9-sdk-links
    [32m•[39m Upstream repository https://github.com/flutter/flutter.git
    [32m•[39m Framework revision nixpkgs000 (), 1970-01-01 00:00:00
    [32m•[39m Engine revision 42d3d75a56
    [32m•[39m Dart version 3.11.5
    [32m•[39m DevTools version 2.54.2
    [32m•[39m Feature flags: enable-web, enable-linux-desktop, enable-macos-desktop, enable-windows-desktop, enable-android, enable-ios, cli-animations,
      enable-native-assets, omit-legacy-version-file, enable-lldb-debugging, enable-uiscene-migration

[31m[✗][39m Android toolchain - develop for Android devices [12ms]
    [31m✗[39m Unable to locate Android SDK.
      Install Android Studio from: https://developer.android.com/studio/index.html
      On first launch it will assist you in installing the Android SDK components.
      (or visit https://flutter.dev/to/linux-android-setup for detailed instructions).
      If the Android SDK has been installed to a custom location, please use
      `flutter config --android-sdk` to update to that location.


[32m[✓][39m Chrome - develop for the web [6ms]
    [32m•[39m CHROME_EXECUTABLE = /nix/store/2lp4b51hq88m0h8m11gh4yb3y4lshy00-ungoogled-chromium-148.0.7778.178/bin/chromium

[32m[✓][39m Linux toolchain - develop for Linux desktop [138ms]
    [32m•[39m clang version 21.1.8
    [32m•[39m cmake version 4.1.2
    [32m•[39m ninja version 1.13.2
    [32m•[39m pkg-config version 0.29.2
    [33m![39m Unable to access driver information using 'eglinfo'.
      It is likely available from your distribution (e.g.: apt install mesa-utils)

[32m[✓][39m Connected device (2 available) [10ms]
    [32m•[39m Linux (desktop) • linux  • linux-x64      • NixOS 26.05 (Yarara) 6.18.32-cachyos-lto
    [32m•[39m Chrome (web)    • chrome • web-javascript • Chromium 148.0.7778.178

[32m[✓][39m Network resources [663ms]
    [32m•[39m All expected network resources are available.

[33m![39m Doctor found issues in 1 category.

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/524846
