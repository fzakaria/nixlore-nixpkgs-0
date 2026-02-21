From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/networking: allow hostName to be an FQDN
Date: Sat, 21 Feb 2026 19:46:08 +0000
Message-ID: <465155.c3939316243@nixpkgs.nixlore.dev>
In-Reply-To: <465155@nixpkgs.nixlore.dev>
References: <465155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465155#issuecomment-3939316243
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * we have fqdn & hostName to allow the cases of both setting hostName to an fqdn and using hostName/domain for that. Is the reason to keep both to make the transition easier (but deprecate the latter) or is there a technical reason to keep both?

@Ma27 I also thought about removing `domain`/`fqdn` entirely [before I made the PR](https://github.com/NixOS/nixpkgs/issues/94011#issuecomment-3520248925), you can check that thread for my reasoning. TLDR, the `hostName`+`domain` system is still useful for giving systems DNS domain names (`hostname -d`) while preserving a single-part `hostname -s`:

https://github.com/NixOS/nixpkgs/blob/466424bb8dd9e186dede64ac030aa3c8cf32f63a/nixos/modules/config/networking.nix#L177-L179

With just an FQDN `hostName` this isn't possible, so I think it makes sense to keep both options. As a bonus this change can also be very backwards-compatible if we do this.

> * this notion of `tryEval config.networking.fqdn` is pretty awkward: if it throws, that'd be an indication that it's in an invalid state, but given we have tryEval this isn't the case? Wouldn't it be better to set it to `null` and wherever we assume a non-null `fqdn`, the module should throw by itself?

That's only for the IPA module in the case of a single-part `hostName` and null `domain` - `fqdn` would throw, so `networking.domain` is substituted with the module's `cfg.domain` since that must have a value set. It's mostly just a convenience thing for that specific module, others just use `fqdn` directly and let nixos throw if it isn't available.
