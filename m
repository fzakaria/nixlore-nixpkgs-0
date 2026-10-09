From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeBinWriter: use structuredAttrs instead of passAsFile, enable strictDeps
Date: Fri, 09 Oct 2026 12:57:29 +0000
Message-ID: <556579.c6081346911@nixpkgs.nixlore.dev>
In-Reply-To: <556579@nixpkgs.nixlore.dev>
References: <556579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556579#issuecomment-6081346911
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you think it's a good idea to bring back `passAsFile` for `__structuredAttrs = true`?
> 
> It is possible to implement at `stdenv.mkDerivation`-level.

I'm not a fan to be honest, there is very little `passAsFile` left in nixpkgs at the moment, and in my experience replacing it it only rarely led to ugly code (in many cases the intermediate file was not necessary at all anymore) - for individual packages / modules that is, this kind of generic function does get some ugly code to be backwards compatible with callers who might rely on the `...Path` variables.

But I also think that in this particular case `content` accepting both a string or a file path was a design mistake that makes this more gnarly than it needed to be (same goes for `makeScriptWriter`).
