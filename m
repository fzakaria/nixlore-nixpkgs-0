From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clang: include dir / idirafter ordering confusion
Date: Thu, 06 Nov 2025 22:09:58 +0000
Message-ID: <442465.c3499575387@nixpkgs.nixlore.dev>
In-Reply-To: <442465@nixpkgs.nixlore.dev>
References: <442465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/442465#issuecomment-3499575387
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, `nixpkgs` always had unexpected include order. It becomes even funnier if you looks at `musl`: https://github.com/NixOS/nixpkgs/issues/142066 . There is also a minor complication that bootstrap process assumes some overridability to avoid things like https://github.com/NixOS/nixpkgs/pull/158047/commits/649ebfbed65189d7d62e4f2fe0e491552308a6f1 expects to fix.

Include orders are somewhat easy to workaround on package-per-package basis. But the main breaker of fake sysroot was the library search paths: lookup of transitive libraries broke completely.

Switching from `-idirafter` to `-isystem` might work. Worth a try and extensive testing. I can help debugging failures if needed.

Note that `-isystem` goes before handling of standard includes. Specifying non-existent `--systroot=` should have removed that, but then you need to fix all the places that relied on it, like `ubootTools` you linked above. And also need to fix `RUNPATH` loss mentioned in https://github.com/NixOS/nixpkgs/pull/213185.
