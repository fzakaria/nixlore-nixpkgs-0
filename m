From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sbcl: 2.6.9 -> 2.6.11
Date: Sun, 06 Dec 2026 11:45:59 +0000
Message-ID: <597534.c7456843179@nixpkgs.nixlore.dev>
In-Reply-To: <597534@nixpkgs.nixlore.dev>
References: <597534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597534#issuecomment-7456843179
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The latest release is 2.6.11 not 2.6.10; might as well bump straight to that.

It looks like `lib.optional finalAttrs.linkableRuntime "sb-linkable-runtime"` causes the build to fail early, since:

>
> New in version 2.6.11, 2026-11-29

>     enhancement: make.sh fails early if <feature> in --with-<feature> and --without-<feature> is not known. Use the unchecked --with%-<feature> and --without%-<feature> options if this is undesirable.

I can't find any references to `:sb-linkable-runtime` in the docs? Maybe it was removed a while back? What's your preference here?
