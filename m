From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fastfetch: 2.62.1 -> 2.63.1
Date: Wed, 27 May 2026 23:28:31 +0000
Message-ID: <519824.c4559517189@nixpkgs.nixlore.dev>
In-Reply-To: <519824@nixpkgs.nixlore.dev>
References: <519824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519824#issuecomment-4559517189
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I checked this against current upstream docs and the 2.63.1 source. The release note calling `libefl` build-only looks stale or imprecise now.

Upstream dependency docs list `libefl` under Linux/FreeBSD libraries used if present at runtime: https://github.com/fastfetch-cli/fastfetch/wiki/Dependencies#linux-and-freebsd

The source matches that: CMake only uses Eet to discover headers and define `FF_HAVE_EET`, but with the default `BINARY_LINK_TYPE=dlopen` it does not link it: https://github.com/fastfetch-cli/fastfetch/blob/2.63.1/CMakeLists.txt#L1545-L1575 and https://github.com/fastfetch-cli/fastfetch/blob/2.63.1/CMakeLists.txt#L1618-L1621

Then the Enlightenment settings code includes `<Eet.h>` for the build and also loads `libeet` at runtime with `FF_LIBRARY_LOAD(libeet, false, "libeet" FF_LIBRARY_EXTENSION, 1)`: https://github.com/fastfetch-cli/fastfetch/blob/2.63.1/src/common/impl/settings.c#L489-L527

So for nixpkgs, keeping `enlightenment.efl` in `buildInputs` and in the wrapper-produced runtime closure is consistent with how the package currently exposes optional dlopen features. I also verified the realized x86_64-linux wrapper contains the EFL lib path in `LD_LIBRARY_PATH`, and `nix why-depends` shows the output depends directly on `efl`, which is expected under this model.
