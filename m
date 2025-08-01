From: "jdelStrother" <jdelStrother@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] remove-references-to: Fix sanitizing headers when filenames have spaces in
Date: Fri, 01 Aug 2025 08:35:52 +0000
Message-ID: <429882.c3143730635@nixpkgs.nixlore.dev>
In-Reply-To: <429882@nixpkgs.nixlore.dev>
References: <429882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429882#issuecomment-3143730635
X-GitHub-Login: jdelStrother
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> /nix/store/nagi3c0xgq3vyjr7c2l50zmf8zn3a6lg-remove-references-to/bin/remove-references-to: line 34: runHook: command not found
> ```
> 
> It doesn't like them.

Yeah, sorry. I thought we might be able to add `source $stdenv/setup` to the top of those scripts to make sure we can use runHook, but I guess they're sometimes used in a context where the stdenv builder isn't available.

I've gone back to manually looping over fixupHooks and just removed the `eval`, which ought to be sufficient to fix running these hooks on paths with spaces in.
