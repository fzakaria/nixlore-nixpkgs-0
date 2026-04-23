From: "kolchurinvv" <kolchurinvv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: flutter335: `flutter create ...` crashes with an error
Date: Thu, 23 Apr 2026 11:09:17 +0000
Message-ID: <507700.c4303885520@nixpkgs.nixlore.dev>
In-Reply-To: <507700@nixpkgs.nixlore.dev>
References: <507700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/507700#issuecomment-4303885520
X-GitHub-Login: kolchurinvv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$: flutter doctor -v
[✓] Flutter (Channel stable, 3.41.6, on NixOS 25.11 (Xantusia) 6.12.82, locale en_US.UTF-8) [18ms]
    • Flutter version 3.41.6 on channel stable at /nix/store/yr51bfwcxci2az4p5j916bpbzg0xp1ab-flutter-3.41.6
    • Upstream repository https://github.com/flutter/flutter.git
    • Framework revision nixpkgs000 (unknown), 1970-01-01 00:00:00
    • Engine revision 425cfb54d0
    • Dart version 3.11.4
    • DevTools version 2.54.2
    • Feature flags: enable-web, enable-linux-desktop, enable-macos-desktop, enable-windows-desktop, enable-android, enable-ios, cli-animations, enable-native-assets, omit-legacy-version-file, enable-lldb-debugging, enable-uiscene-migration

[✓] Android toolchain - develop for Android devices (Android SDK version 36.0.0) [606ms]
    • Android SDK at /nix/store/xq6ki8xncnh0hsg6bq2v22b86z0nfcyb-androidsdk/libexec/android-sdk
    • Emulator version 36.1.9.0 (build_id 13823996) (CL:N/A)
    • Platform android-36, build-tools 36.0.0
    • ANDROID_HOME = /nix/store/xq6ki8xncnh0hsg6bq2v22b86z0nfcyb-androidsdk/libexec/android-sdk
    • ANDROID_SDK_ROOT = /nix/store/xq6ki8xncnh0hsg6bq2v22b86z0nfcyb-androidsdk/libexec/android-sdk
    • Java binary at: /nix/store/kiaiabxhnl2a15zpiamqvg13wfx1ikal-openjdk-21.0.10+7/lib/openjdk/bin/java
      This JDK is specified by the JAVA_HOME environment variable.
      To manually set the JDK path, use: `flutter config --jdk-dir="path/to/jdk"`.
    • Java version OpenJDK Runtime Environment (build 21.0.10+7-nixos)
    • All Android licenses accepted.

[✓] Chrome - develop for the web [8ms]
    • CHROME_EXECUTABLE = /nix/store/d353y5jnirwjpibab1wa9z47v16i5p87-google-chrome-147.0.7727.101/bin/google-chrome-stable

[✓] Linux toolchain - develop for Linux desktop [301ms]
    • clang version 21.1.8
    • cmake version 4.1.2
    • ninja version 1.13.2
    • pkg-config version 0.29.2
    • OpenGL core renderer: NVIDIA GeForce RTX 5080/PCIe/SSE2
    • OpenGL core version: 4.6.0 NVIDIA 580.142
    • OpenGL core shading language version: 4.60 NVIDIA
    • OpenGL ES renderer: NVIDIA GeForce RTX 5080/PCIe/SSE2
    • OpenGL ES version: OpenGL ES 3.2 NVIDIA 580.142
    • OpenGL ES shading language version: OpenGL ES GLSL ES 3.20
    • GL_EXT_framebuffer_blit: yes
    • GL_EXT_texture_format_BGRA8888: yes

[✓] Connected device (3 available) [194ms]
    • sdk gphone64 x86 64 (mobile) • emulator-5554 • android-x64    • Android 16 (API 36) (emulator)
    • Linux (desktop)              • linux         • linux-x64      • NixOS 25.11 (Xantusia) 6.12.82
    • Chrome (web)                 • chrome        • web-javascript • Google Chrome 147.0.7727.101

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
      #8      _rootRunUnary (dart:async/zone_root.dart:48:47)
      #9      _CustomZone.runUnary (dart:async/zone.dart:733:19)
      <asynchronous suspension>
      #10     SecureSocket.startConnect.<anonymous closure>.<anonymous closure> (dart:io/secure_socket.dart:94:9)
      <asynchronous suspension>
      #11     _ConnectionTarget.connect.<anonymous closure>.<anonymous closure> (dart:_http/http_impl.dart:2711:11)
      <asynchronous suspension>
      #12     _HttpClient._openUrl.<anonymous closure> (dart:_http/http_impl.dart:3029:7)
      <asynchronous suspension>
      #13     HttpHostValidator._checkHostAvailability (package:flutter_tools/src/http_host_validator.dart:53:37)
      <asynchronous suspension>
      #14     Future.wait.<anonymous closure> (dart:async/future.dart:546:21)
      <asynchronous suspension>
      #15     HttpHostValidator.validateImpl (package:flutter_tools/src/http_host_validator.dart:126:7)
      <asynchronous suspension>
      #16     DoctorValidator.validate (package:flutter_tools/src/doctor_validator.dart:58:37)
      <asynchronous suspension>
      #17     Future.any.onValue (dart:async/future.dart:637:5)
      <asynchronous suspension>


! Doctor found issues in 1 category.
```
with flake.nix:
```
  inputs = {
    flake-utils.url = "github:numtide/flake-utils";
    nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-unstable";
  };
...
 {
        devShell = with pkgs; mkShell rec {
          buildInputs = [
          flutter
....
```
