From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastfetch-unwrapped: migrate from fastfetch.minimal
Date: Mon, 10 Aug 2026 08:03:14 +0000
Message-ID: <531869.c5237516751@nixpkgs.nixlore.dev>
In-Reply-To: <531869@nixpkgs.nixlore.dev>
References: <531869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531869#issuecomment-5237516751
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh holy shit this is so cursed-
Okay, so let me know if i got this right. Libraries are added as `buildInput`, because cmake scans for them, but doesn' actually *link* the libraries. Instead, libraries are being loaded via `dlopen()`, for which the wrapper sets `LD_LIBRARY_PATH`. So the build inputs are needed to build so cmake is happy, but aren't put into runtime closure if not put into LD_LIBRARY_PATH in the wrapper. Trying to override `fastfetch-unwrapped` to avoid build dependencies too is now basically unsupported, unless also overriding cmake flags to disable stuff for good. Overriding `fastfetch-unwrapped` will then cause all other (remaining) dependencies to be downloaded, to fulfill requirement scans. We do not use `FF_DISABLE_DLOPEN` to actually link against the libraries directly.

I still don't like this, because the maintenance burden removing crusty stuff doesn't care much about what is runtime or build time, but at least it is slightly less bad than i thought...
