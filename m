From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jellyfin-media-player: 1.12.0 -> ???
Date: Thu, 27 Nov 2025 08:23:13 +0000
Message-ID: <465340.c3584687086@nixpkgs.nixlore.dev>
In-Reply-To: <465340@nixpkgs.nixlore.dev>
References: <465340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465340#issuecomment-3584687086
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do we know what's broken exactly? Could somebody paste failed build log somewhere?

it is not actually broken but darwin isn't marked as supported. We just need to add darwin to meta.platforms of mpvqt and a qtcmake derivation

This pr works with the Randy patch on Randy's darwin device but not my darwin device. There is other error on my device:

```
Detected locale "C" with character encoding "US-ASCII", which is not UTF-8. Qt depends on a UTF-8 locale, and has switched to "UTF-8" instead. If this causes problems, reconfigure your locale. See the locale(1) manual for more information. DisplayManager : unable to retrieve current video mode Slot for host command missing, or has incorrect signature! [49587:259:1127/153935.932187:ERROR:service_utils.cc(339)] Skia Graphite backend = "" not found - falling back to Ganesh! [49587:259:1127/153935.936711:ERROR:service_utils.cc(339)] Skia Graphite backend = "" not found - falling back to Ganesh! libc++abi: terminating due to uncaught exception of type FatalException: std::exception Received signal 6  [0x00011d6444b0]  [0x00011d62f9f0]  [0x00011d6443c8]  [0x0001992216a4]  [0x0001991e7848]  [0x0001990f09e4]  [0x00019919d384]  [0x00019918bcd8]  [0x000198e10de4]  [0x00019919c698]  [0x00019919fc30]  [0x00019919fbd8]  [0x00010098afb0]  [0x000104d98508]  [0x0001033f97a8]  [0x0001033f9cc0]  [0x0001009876b0]  [0x000198e46b98] [end of stack trace] zsh: abort      nix run .#jellyfin-media-player --impure
```
