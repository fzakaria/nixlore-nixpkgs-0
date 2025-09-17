From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] mautrix-{gmessages,meta,signal,slack,whatsapp}: remove olm in favor of goolm
Date: Wed, 17 Sep 2025 09:39:35 +0000
Message-ID: <443522.c3302164607@nixpkgs.nixlore.dev>
In-Reply-To: <443522@nixpkgs.nixlore.dev>
References: <443522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443522#issuecomment-3302164607
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm definitely no expert in this area either, but it seems weird to keep such older dependencies around that are known to have security issues.

The problem is that nixpkgs currently has an unfortunate all-or-nothing approach: either you don't mark it as insecure, then everything behaves as if nothing happened or it gets handled as if it's an RCE (i.e. eval is blocked, no CI coverage at all).

There was an RFC that was supposed to add warnings in a structured format to packages, but the implementation has -- to my knowledge -- stalled. This would be something, e.g. libolm would benefit from.

And yes, the situation in the ecosystem is definitely sad! Back when the vulnerability was disclosed, it wasn't fixed because libolm was effectively dead, but everything in the ecosystem was using it (with the exception of I _think_ the Rust sdk).

I don't think that replacing olm with experimental stuff helps here.
IMHO the better way to approach this would be getting the rfc127 implementation and make use of it e.g. here.
