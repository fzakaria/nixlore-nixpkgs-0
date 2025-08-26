From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] shader-slang: fix LLVM build
Date: Tue, 26 Aug 2025 18:03:00 +0000
Message-ID: <436961.c3225186759@nixpkgs.nixlore.dev>
In-Reply-To: <436961@nixpkgs.nixlore.dev>
References: <436961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436961#issuecomment-3225186759
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So it seems like slang-llvm is indeed not meant to be used by libslang or slangc, but the intention is that others can link against `lib/libslang-llvm.so` if they want.
> 
> @niklaskorz I don't see `lib/libslang-llvm.so` in the `shader-slang-llvm` package when I build it though; do you know why?

I see, in that case it might be best to always build it and move it to a separate output `llvm` (so instead of having a package `shader-slang-llvm`, it would be accessed as `shader-slang.llvm`).

As for why the library is missing from the output, that is because the target is missing the `INSTALL` property. We could patch it in manually if not installing the library is intended by upstream.
