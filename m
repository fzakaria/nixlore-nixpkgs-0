From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGoModule: warn for passthru.overrideModAttrs lost after overriding
Date: Sun, 02 Nov 2025 04:57:25 +0000
Message-ID: <434546.c3477456173@nixpkgs.nixlore.dev>
In-Reply-To: <434546@nixpkgs.nixlore.dev>
References: <434546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434546#issuecomment-3477456173
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hmm, I decided to make this passthru non-overridable in #457308 (by setting it on the right of `//`), I guess I'll need to revert this too?

Nope.

1. The change proposed in #457308 does not prevent `passthru` from being overridden with `<pkg>.overrideAttrs`, and this PR (#434546) is to prevent `passthru.overrideModAttrs` from being removed from `passthru` after `<pkg>.overrideAttrs` overriding.

2. Hacks to prevent `<pkg>.overrideAttrs` from changing `passthru.overrideModAttrs` is not what we want, as the existence of `passthru.overrideModAttrs` is mainly to allow `goModule` to be overridden while also allowing `vendorHash` to be overridden as `null`.
