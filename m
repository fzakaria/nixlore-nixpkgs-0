From: "pmilic021" <pmilic021@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dotnet-sdk: crashes at startup on macOS 26.4.1 (SIGABRT in ICU locale code)
Date: Wed, 22 Apr 2026 11:39:38 +0000
Message-ID: <512070.c4295845025@nixpkgs.nixlore.dev>
In-Reply-To: <512070@nixpkgs.nixlore.dev>
References: <512070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/512070#issuecomment-4295845025
X-GitHub-Login: pmilic021
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! Ran the tests you suggested but got confused results. Instead of failing, your tests pass actually, but the crash reproduces every time interactively. The crash report though shows two different ICUs loaded in the same process.

| Attribute | Result |
|---|---|
| `dotnetCorePackages.sdk_8_0.tests.version` | ✅ `8.0.415` |
| `dotnetCorePackages.sdk_8_0-bin.tests.version` | ✅ `8.0.415` |
| `dotnetCorePackages.sdk_9_0.tests.version` | ✅ `9.0.306` |
| `dotnetCorePackages.sdk_10_0.tests.version` | ✅ `10.0.100-rc.2.25502.107` |
| `dotnetCorePackages.sdk_11_0.tests.version` | ❌ attribute not found in 25.11 |
| `dotnetCorePackages.sdk_8_0-bin.tests.console.cs.run` | ✅ builds and runs a console app |

All tests pass inside the Nix build sandbox (including `console.cs.run`, which actually builds and executes a C# app).

I double checked again interactively and it still crashes:
```
$ dotnet --version   (SIGABRT)
$ dotnet --info      (SIGABRT)
$ dotnet --list-sdks (works: 8.0.416 [/nix/store/.../share/dotnet/sdk])
```
btw crash is deterministic and reproduces with:
- Locale unset / `LC_ALL=C` / `LC_ALL=en_US.UTF-8` / `LC_ALL=hr_HR.UTF-8` (all abort identically)
- Stripped environment (`env -i HOME=/tmp PATH=... dotnet --info`) (still aborts)
- Empty `HOME` (`HOME=/tmp/empty-home`) (still aborts)
- `~/.dotnet` moved aside (not sure why  have it even - still aborts)

So it's not environment, locale, or user config. I was mislead by the workaround tbh, and the crash report mentioning the ICU.

------------------

Digging further with help from AI, seems like two ICUs loaded simultaneously

`~/Library/Logs/DiagnosticReports/dotnet-*.ips` image map for the frames involved:

| imageIndex | name | path |
|---|---|---|
| 3 | `libcoreclr.dylib` | `/Volumes/VOLUME/*/libcoreclr.dylib` (Nix) |
| 7 | `libicuuc.76.1.dylib` | `/Volumes/VOLUME/*/libicuuc.76.1.dylib` (Nix) |
| 9 | `libicui18n.76.1.dylib` | `/Volumes/VOLUME/*/libicui18n.76.1.dylib` (Nix) |
| 14 | `libicucore.A.dylib` | `/usr/lib/libicucore.A.dylib` (Apple system) |

Crashed thread (top frames):
```
__pthread_kill
pthread_kill
__abort
abort
icu::Locale::Payload::move(icu::Locale::Payload&&)                         [img 14 — Apple libicucore]
icu::Locale::Locale(icu::Locale&&)                                         [img 14 — Apple libicucore]
icu::number::UnlocalizedNumberFormatter::UnlocalizedNumberFormatter(...)   [img 14 — Apple libicucore]
icu::number::NumberFormatterSettings<...>::macros(...)                     [img 14 — Apple libicucore]
icu::number::impl::NumberPropertyMapper::create(...)                       [img  9 — Nix ICU 76.1]
icu::DecimalFormat::touch(UErrorCode&)                                     [img  9 — Nix ICU 76.1]
icu::DecimalFormat::DecimalFormat(...)                                     [img  9 — Nix ICU 76.1]
icu::NumberFormat::makeInstance(...)                                       [img  9 — Nix ICU 76.1]
icu::LocaleCacheKey<...>::createObject(...)                                [img  9 — Nix ICU 76.1]
icu::UnifiedCache::_get(...)                                               [img  7 — Nix ICU 76.1]
...
unum_open                                                                  [img  9 — Nix ICU 76.1]
GetLocaleInfoDecimalFormatSymbol                                           [img  3 — libcoreclr]
GlobalizationNative_GetLocaleInfoString                                    [img  3 — libcoreclr]
<managed frames>                                                           [img 15]
CallDescrWorkerInternal / RunMain / ExecuteMainMethod / ...                [img  3 — libcoreclr]
```
So both Nix-provided ICU 76.1 (`libicuuc`, `libicui18n`) AND Apple's system `libicucore.A.dylib` are loaded into the process. My guess is that the handover/mismatch happens at some point where apple lib would tolerate it before latest update, now it is strickter about it and crashes instead?
