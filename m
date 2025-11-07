From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-25.05] firefox-{devedition,beta}-unwrapped: 144.0b9 -> 145.0b9
Date: Fri, 07 Nov 2025 13:34:16 +0000
Message-ID: <459417.c3502602053@nixpkgs.nixlore.dev>
In-Reply-To: <459417@nixpkgs.nixlore.dev>
References: <459417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459417#issuecomment-3502602053
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails to build on aarch64-darwin.
```
/nix/store/v237ly0c89z1yncgxxa50i5gmcx6c3gk-clang-wrapper-19.1.7/bin/clang++ -isysroot /nix/store/mkxi94xrzzpf62y9b04skjrsiy5w1kdy-apple-sdk-15.2/Platforms/MacOSX.platform/Developer/SDKs/MacOSX15.sdk -mmacosx-version-min=11.3 -stdlib=libc++ -o Unified_cpp_ipc_chromium1.o -c  -I/nix/var/nix/builds/nix-58507-951370375/f>
In file included from Unified_cpp_ipc_chromium1.cpp:47:
/nix/var/nix/builds/nix-58507-951370375/firefox-145.0/ipc/chromium/src/base/time_mac.cc:53:3: warning: 'CFGregorianDate' is deprecated: first deprecated in macOS 10.10 - Use CFCalendar or NSCalendar API instead [-Wdeprecated-declarations]
   53 |   CFGregorianDate date;
      |   ^
/nix/store/mkxi94xrzzpf62y9b04skjrsiy5w1kdy-apple-sdk-15.2/Platforms/MacOSX.platform/Developer/SDKs/MacOSX15.sdk/System/Library/Frameworks/CoreFoundation.framework/Headers/CFDate.h:72:3: note: 'CFGregorianDate' has been explicitly marked deprecated here
   72 | } CFGregorianDate API_DEPRECATED("Use CFCalendar or NSCalendar API instead", macos(10.4, 10.10), ios(2.0, 8.0), watchos(2.0, 2.0), tvos(9.0, 9.0));
      |   ^
In file included from Unified_cpp_ipc_chromium1.cpp:47:
/nix/var/nix/builds/nix-58507-951370375/firefox-145.0/ipc/chromium/src/base/time_mac.cc:65:28: warning: 'CFGregorianDateGetAbsoluteTime' is deprecated: first deprecated in macOS 10.10 - Use CFCalendar or NSCalendar API instead [-Wdeprecated-declarations]
   65 |   CFAbsoluteTime seconds = CFGregorianDateGetAbsoluteTime(date, time_zone) +
      |                            ^
/nix/store/mkxi94xrzzpf62y9b04skjrsiy5w1kdy-apple-sdk-15.2/Platforms/MacOSX.platform/Developer/SDKs/MacOSX15.sdk/System/Library/Frameworks/CoreFoundation.framework/Headers/CFDate.h:97:16: note: 'CFGregorianDateGetAbsoluteTime' has been explicitly marked deprecated here
   97 | CFAbsoluteTime CFGregorianDateGetAbsoluteTime(CFGregorianDate gdate, CFTimeZoneRef tz) API_DEPRECATED("Use CFCalendar or NSCalendar API instead", macos(10.4, 10.10), ios(2.0, 8.0), watchos(2.0, 2.0), tvos(9.0, 9.0));
      |                ^
In file included from Unified_cpp_ipc_chromium1.cpp:47:
/nix/var/nix/builds/nix-58507-951370375/firefox-145.0/ipc/chromium/src/base/time_mac.cc:76:3: warning: 'CFGregorianDate' is deprecated: first deprecated in macOS 10.10 - Use CFCalendar or NSCalendar API instead [-Wdeprecated-declarations]
   76 |   CFGregorianDate date = CFAbsoluteTimeGetGregorianDate(seconds, time_zone);
      |   ^
/nix/store/mkxi94xrzzpf62y9b04skjrsiy5w1kdy-apple-sdk-15.2/Platforms/MacOSX.platform/Developer/SDKs/MacOSX15.sdk/System/Library/Frameworks/CoreFoundation.framework/Headers/CFDate.h:72:3: note: 'CFGregorianDate' has been explicitly marked deprecated here
   72 | } CFGregorianDate API_DEPRECATED("Use CFCalendar or NSCalendar API instead", macos(10.4, 10.10), ios(2.0, 8.0), watchos(2.0, 2.0), tvos(9.0, 9.0));
      |   ^
In file included from Unified_cpp_ipc_chromium1.cpp:47:
/nix/var/nix/builds/nix-58507-951370375/firefox-145.0/ipc/chromium/src/base/time_mac.cc:76:26: warning: 'CFAbsoluteTimeGetGregorianDate' is deprecated: first deprecated in macOS 10.10 - Use CFCalendar or NSCalendar API instead [-Wdeprecated-declarations]
   76 |   CFGregorianDate date = CFAbsoluteTimeGetGregorianDate(seconds, time_zone);
      |                          ^
/nix/store/mkxi94xrzzpf62y9b04skjrsiy5w1kdy-apple-sdk-15.2/Platforms/MacOSX.platform/Developer/SDKs/MacOSX15.sdk/System/Library/Frameworks/CoreFoundation.framework/Headers/CFDate.h:100:17: note: 'CFAbsoluteTimeGetGregorianDate' has been explicitly marked deprecated here
  100 | CFGregorianDate CFAbsoluteTimeGetGregorianDate(CFAbsoluteTime at, CFTimeZoneRef tz) API_DEPRECATED("Use CFCalendar or NSCalendar API instead", macos(10.4, 10.10), ios(2.0, 8.0), watchos(2.0, 2.0), tvos(9.0, 9.0));
      |                 ^
In file included from Unified_cpp_ipc_chromium1.cpp:92:
/nix/var/nix/builds/nix-58507-951370375/firefox-145.0/ipc/chromium/src/chrome/common/ipc_channel_mach.cc:10:10: fatal error: 'sys/fileport.h' file not found
   10 | #include <sys/fileport.h>
      |          ^~~~~~~~~~~~~~~~
4 warnings and 1 error generated.
make[3]: *** [/nix/var/nix/builds/nix-58507-951370375/firefox-145.0/config/rules.mk:670: Unified_cpp_ipc_chromium1.o] Error 1
make[3]: *** Waiting for unfinished jobs....
make[3]: Entering directory '/nix/var/nix/builds/nix-58507-951370375/firefox-145.0/objdir/ipc/glue'
mkdir -p '.deps/'
/nix/store/v237ly0c89z1yncgxxa50i5gmcx6c3gk-clang-wrapper-19.1.7/bin/clang++ -isysroot /nix/store/mkxi94xrzzpf62y9b04skjrsiy5w1kdy-apple-sdk-15.2/Platforms/MacOSX.platform/Developer/SDKs/MacOSX15.sdk -mmacosx-version-min=11.3 -stdlib=libc++ -o BackgroundChildImpl.o -c  -I/nix/var/nix/builds/nix-58507-951370375/firefox>
make[3]: Leaving directory '/nix/var/nix/builds/nix-58507-951370375/firefox-145.0/objdir/ipc/chromium'
make[2]: *** [/nix/var/nix/builds/nix-58507-951370375/firefox-145.0/config/recurse.mk:72: ipc/chromium/target-objects] Error 2
make[2]: *** Waiting for unfinished jobs....
/nix/store/v237ly0c89z1yncgxxa50i5gmcx6c3gk-clang-wrapper-19.1.7/bin/clang++ -isysroot /nix/store/mkxi94xrzzpf62y9b04skjrsiy5w1kdy-apple-sdk-15.2/Platforms/MacOSX.platform/Developer/SDKs/MacOSX15.sdk -mmacosx-version-min=11.3 -stdlib=libc++ -o BackgroundParentImpl.o -c  -I/nix/var/nix/builds/nix-58507-951370375/firefo>
/nix/store/v237ly0c89z1yncgxxa50i5gmcx6c3gk-clang-wrapper-19.1.7/bin/clang++ -isysroot /nix/store/mkxi94xrzzpf62y9b04skjrsiy5w1kdy-apple-sdk-15.2/Platforms/MacOSX.platform/Developer/SDKs/MacOSX15.sdk -mmacosx-version-min=11.3 -stdlib=libc++ -o CrossProcessSemaphore_mach.o -c  -I/nix/var/nix/builds/nix-58507-951370375/>
/nix/store/v237ly0c89z1yncgxxa50i5gmcx6c3gk-clang-wrapper-19.1.7/bin/clang++ -isysroot /nix/store/mkxi94xrzzpf62y9b04skjrsiy5w1kdy-apple-sdk-15.2/Platforms/MacOSX.platform/Developer/SDKs/MacOSX15.sdk -mmacosx-version-min=11.3 -stdlib=libc++ -o GeckoChildProcessHost.o -c  -I/nix/var/nix/builds/nix-58507-951370375/firef>
/nix/store/v237ly0c89z1yncgxxa50i5gmcx6c3gk-clang-wrapper-19.1.7/bin/clang++ -isysroot /nix/store/mkxi94xrzzpf62y9b04skjrsiy5w1kdy-apple-sdk-15.2/Platforms/MacOSX.platform/Developer/SDKs/MacOSX15.sdk -mmacosx-version-min=11.3 -stdlib=libc++ -o Unified_cpp_ipc_glue0.o -c  -I/nix/var/nix/builds/nix-58507-951370375/firef>
/nix/store/v237ly0c89z1yncgxxa50i5gmcx6c3gk-clang-wrapper-19.1.7/bin/clang++ -isysroot /nix/store/mkxi94xrzzpf62y9b04skjrsiy5w1kdy-apple-sdk-15.2/Platforms/MacOSX.platform/Developer/SDKs/MacOSX15.sdk -mmacosx-version-min=11.3 -stdlib=libc++ -o Unified_cpp_ipc_glue1.o -c  -I/nix/var/nix/builds/nix-58507-951370375/firef>
/nix/store/v237ly0c89z1yncgxxa50i5gmcx6c3gk-clang-wrapper-19.1.7/bin/clang++ -isysroot /nix/store/mkxi94xrzzpf62y9b04skjrsiy5w1kdy-apple-sdk-15.2/Platforms/MacOSX.platform/Developer/SDKs/MacOSX15.sdk -mmacosx-version-min=11.3 -stdlib=libc++ -o Unified_cpp_ipc_glue2.o -c  -I/nix/var/nix/builds/nix-58507-951370375/firef>
/nix/store/v237ly0c89z1yncgxxa50i5gmcx6c3gk-clang-wrapper-19.1.7/bin/clang++ -isysroot /nix/store/mkxi94xrzzpf62y9b04skjrsiy5w1kdy-apple-sdk-15.2/Platforms/MacOSX.platform/Developer/SDKs/MacOSX15.sdk -mmacosx-version-min=11.3 -stdlib=libc++ -o Unified_cpp_ipc_glue3.o -c  -I/nix/var/nix/builds/nix-58507-951370375/firef>
/nix/store/v237ly0c89z1yncgxxa50i5gmcx6c3gk-clang-wrapper-19.1.7/bin/clang++ -isysroot /nix/store/mkxi94xrzzpf62y9b04skjrsiy5w1kdy-apple-sdk-15.2/Platforms/MacOSX.platform/Developer/SDKs/MacOSX15.sdk -mmacosx-version-min=11.3 -stdlib=libc++ -o Unified_cpp_ipc_glue4.o -c  -I/nix/var/nix/builds/nix-58507-951370375/firef>
/nix/store/v237ly0c89z1yncgxxa50i5gmcx6c3gk-clang-wrapper-19.1.7/bin/clang++ -isysroot /nix/store/mkxi94xrzzpf62y9b04skjrsiy5w1kdy-apple-sdk-15.2/Platforms/MacOSX.platform/Developer/SDKs/MacOSX15.sdk -mmacosx-version-min=11.3 -stdlib=libc++ -o Unified_mm_ipc_glue0.o -c  -I/nix/var/nix/builds/nix-58507-951370375/firefo>
In file included from Unified_mm_ipc_glue0.mm:11:
/nix/var/nix/builds/nix-58507-951370375/firefox-145.0/ipc/glue/ProcessUtils_mac.mm:92:9: warning: 'GetCurrentProcess' is deprecated: first deprecated in macOS 10.9 [-Wdeprecated-declarations]
   92 |   if (::GetCurrentProcess(&psn) != noErr) {
      |         ^
/nix/store/mkxi94xrzzpf62y9b04skjrsiy5w1kdy-apple-sdk-15.2/Platforms/MacOSX.platform/Developer/SDKs/MacOSX15.sdk/System/Library/Frameworks/ApplicationServices.framework/Frameworks/HIServices.framework/Headers/Processes.h:351:1: note: 'GetCurrentProcess' has been explicitly marked deprecated here
  351 | GetCurrentProcess(ProcessSerialNumber * pPSN)               AVAILABLE_MAC_OS_X_VERSION_10_0_AND_LATER_BUT_DEPRECATED_IN_MAC_OS_X_VERSION_10_9;
      | ^
1 warning generated.
```
cc @booxter
