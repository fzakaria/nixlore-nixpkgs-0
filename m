From: "DrymarchonShaun" <DrymarchonShaun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] millennium: init at 3.6.2
Date: Sun, 16 Aug 2026 22:48:29 +0000
Message-ID: <538226.c5310066645@nixpkgs.nixlore.dev>
In-Reply-To: <538226@nixpkgs.nixlore.dev>
References: <538226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538226#issuecomment-5310066645
X-GitHub-Login: DrymarchonShaun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also, to reduce the amount of messing with the Steam package's internals, can the correct `MILLENNIUM_RUNTIME_PATH` be hardcoded at build time? It should be known already.

~~Okay, so I tried this but the issue I'm running into is I would need to set the path for the library (defined [here](https://github.com/SteamClientHomebrew/Millennium/blob/816514f939ce8696ae8262b4e0c2123f593db08c/src/system/environment.cc#L166)) to `[MAIN_MILLENNIUM_PACKAGE_$OUT]/lib/millennium/libmillennium_x86.so`. AFAICT that's not possible, as 1. You can't use `${placeholder "out"}` in a `substituteInPlace` in the main package, because the `millennium-32-bit-libs` subpackage inherits the unpatched source, (which is where that file gets compiled) and 2. Using the subpackage's `patchPhase` means `${placeholder "out"}` resolves to *its* $out, not the main package's. While steam *does* load it when its done that way, since the runtime path is set to the 32-bit subpackage, the 64-bit libraries don't exist in the right location (next to the 32-bit libs, AFAICT), and steam fails to actually load fully.~~

~~EDIT: actually testing one more thing~~

I was able to do it, I ended up just making the 32-bit subpackage the main package, and kept the 64-bit subpackage (and the vendored typescript dependecies) as it was, just under the 32-bit package instead. IMO somewhat of a simplification of the package, and better reflects how the package actually works (from my understanding, the 64 bit parts are helper bits for the main library that's 32-bit)

_New_ new nxipkgs-review (also pulls in the `steamWithMillennium` package from the other branch I had and removes the stuff in the `steam` package)
## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review`
Commit: `a850f7b6a9750a2d132bf3fe45087e2032125306`

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- millennium
- steamWithMillennium
