From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGoModule: intersect given and available `meta.platforms`
Date: Sun, 02 Nov 2025 11:23:01 +0000
Message-ID: <457308.r3408747595@nixpkgs.nixlore.dev>
In-Reply-To: <457308@nixpkgs.nixlore.dev>
References: <457308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457308#pullrequestreview-3408747595
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I like the `meta` change!

The `passthru` change is reasonable, though I'm not 100% sure if it we need to add a release note for this change as it does touch the interface.

Here's a brief history of the current `passthru` design:

The design decision (I made in #225051 ) about the current `passthru` precedence predates the final version of `lib.extendMkDerivation`. At that time, I was still hoping that we could eventually pass everything directly into `stdenv.mkDerivation` (i.e., no `removeAttrs` or `excludeDrvArgNames`) and turn language- and framework-specific build helpers into attribute overlays one could load via `overrideAttrs` during package definition. (See comment https://github.com/NixOS/nixpkgs/pull/234651#issuecomment-2012342972 for the motivation.)

I changed my mind after participating in the `__structuredAttrs = true` conversion. Backward compatibility can only be made possible with `excludeDrvArgNames`. Even `stdenv.mkDerivation` itself excludes `env` when `__structuredAttrs` is `false`. Comment https://github.com/NixOS/nixpkgs/pull/234651#issuecomment-2525260937 explains this in detail.

Reviewed-by: ShamrockLee <ShamrockLee@users.noreply.github.com>
