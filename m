From: "roconnor" <roconnor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ecm
Date: Sat, 30 Aug 2025 22:56:46 +0000
Message-ID: <437228.c3239592069@nixpkgs.nixlore.dev>
In-Reply-To: <437228@nixpkgs.nixlore.dev>
References: <437228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437228#issuecomment-3239592069
X-GitHub-Login: roconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the `"--enable-gmp-cflags=false"` might be better, but this sort of autoconf hacking is beyond my paygrade.  It looks like this flag is related to dealing with weird build environments, but we have fairly good control over our build environment in nixpkgs, so disabling it is probably fine.  When cross-compiling this feature, whatever it is doing, is disabled anyways, so it cannot be that important.

~P.S. There is this [unreleased patch upstream](https://gitlab.inria.fr/zimmerma/ecm/-/commit/20ce4299b210e3b714bb5f4c70e2f2cef0d342d5) which might be relevant, but probably isn't.~

Edit: Yeah, I think that upstream patch isn't relevant.
