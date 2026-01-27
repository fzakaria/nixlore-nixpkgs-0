From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] mkFont: init builder (also migrate fonts as proof-of-concept)
Date: Tue, 27 Jan 2026 15:59:58 +0000
Message-ID: <483493.c3806033125@nixpkgs.nixlore.dev>
In-Reply-To: <483493@nixpkgs.nixlore.dev>
References: <483493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483493#issuecomment-3806033125
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@emilazy made a detailed case against introducing new builder functions (in favor of hooks) in #443122 that seems relevant here:

> Yes, I do think that composability is a significant issue here. It's true that this hook is only adding defaults and transforming its arguments a bit, but that is ultimately *all* custom build functions do. The problem is that you can only ever have one of them.
>
> [...]
>
> So, yes, in a world where `buildKernelModule` is the *only* build helper and everything else is a hook, it would have no disadvantages in terms of composition over `stdenv.mkDerivation`. But this is precisely what not composing looks like – things are only fine when there's only one choice! As soon as you introduce another build helper, you can run into cases where you want both of them but can't have them. That's why we should ideally *only* have `stdenv.mkDerivation`, with everything else being a composable hook on top.
>
> `lib.extendMkDerivation` is a great improvement to ensure that features like `finalAttrs` work with our builder functions, but it doesn't solve their fundamental problems, and we should avoid introducing more when we can.
