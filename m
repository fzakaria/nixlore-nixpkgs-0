From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nuspell: build man pages in separate derivation
Date: Wed, 27 Aug 2025 16:47:33 +0000
Message-ID: <437567.c3228972654@nixpkgs.nixlore.dev>
In-Reply-To: <437567@nixpkgs.nixlore.dev>
References: <437567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437567#issuecomment-3228972654
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Note that this is not an isolated issue. Maybe we should be thinking of a clean way to split documentation into separate derivations where possible without making this more confusing for users as a Nixpkgs wide convention – instead of relying on outputs which just reduces download size.

In general I like that direction, but we'd need a way to actually do that first. I only have experience of 3-4 packages now, so we might not have enough data to see whether a generic solution is feasible or not.

I am currently stuck with `rdma-core`, where I couldn't find a way to *only* build the man pages, yet.

One generic way of doing this would be to:
- Have `enableManpages ? false` for all these.
- Have a separate `-man` output in this case.
- Provide `passthru = lib.optionalAttrs (!enableManpages) { man = (finalAttrs.finalPackage.override { enableManpages = true; }).man; };`.

But this would require building the full package twice in general. That's a bit annoying ...

But it would get you:
- a regular man output when the flag is enabled
- the man output of that man-enabled package as a passthru, even when the flag is disabled for the current derivation
