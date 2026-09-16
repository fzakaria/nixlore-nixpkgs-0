From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] telegram-desktop: 7.1.5 -> 7.2.8
Date: Wed, 16 Sep 2026 00:24:08 +0000
Message-ID: <562377.c5690132942@nixpkgs.nixlore.dev>
In-Reply-To: <562377@nixpkgs.nixlore.dev>
References: <562377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562377#issuecomment-5690132942
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(For those wondering like me...)

It broke Darwin:
```
Triggered by Thread: 0

Exception Type:    EXC_CRASH (SIGABRT)
Exception Codes:   0x0000000000000000, 0x0000000000000000

Termination Reason:  Namespace DYLD, Code 1, Library missing
Library not loaded: /Volumes/VOLUME/*/libtlottie.dylib
Referenced from: <44163696-3D6B-3BE2-9F9E-ABABFF40F528> /Volumes/VOLUME/*/Telegram.app/Contents/MacOS/.Telegram-wrapped
Reason: tried: '/Volumes/VOLUME/*/libtlottie.dylib' (no such file), '/System/Volumes/Preboot/Cryptexes/OS/Volumes/VOLUME/*/libtlottie.dylib' (no such file), '/Volumes/VOLUME/*/libtlottie.dylib' (no such file)
(terminated at launch; ignore backtrace)

Dyld Error Message:
  1


Thread 0 Crashed:
0   dyld                          	       0x188099b84 __abort_with_payload + 8
1   dyld                          	       0x1881271fc abort_with_payload_wrapper_internal + 104
2   dyld                          	       0x188127230 abort_with_payload + 16
3   dyld                          	       0x1880b9504 dyld4::halt(char const*, dyld4::StructuredError const*) + 312
4   dyld                          	       0x1880b5718 dyld4::prepare(dyld4::APIs&, mach_o::UnsafeHeader const*) + 4784
5   dyld                          	       0x1880b444c dyld4::start(dyld4::KernelArgs*, void*, void*, unsigned long long)::$_1::operator()() const + 320
6   dyld                          	       0x1880b3da8 start + 6904

```
And it's fixed in https://github.com/NixOS/nixpkgs/pull/563376
