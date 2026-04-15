From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/stdenv: add a note about `__structuredAttrs`
Date: Wed, 15 Apr 2026 17:19:24 +0000
Message-ID: <509970.r4115106675@nixpkgs.nixlore.dev>
In-Reply-To: <509970@nixpkgs.nixlore.dev>
References: <509970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509970#pullrequestreview-4115106675
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM on the whole. I've left ~~some~~ (a lot of) minor and/or subjective wording suggestions.

The most significant things for me are putting too much emphasis on `env` (implicitly discouraging use of structured shell variables) and whether we need a similar warning about `passAsFile`?

[`passAsFile`](https://nix.dev/manual/nix/2.34/language/advanced-attributes.html#adv-attr-passAsFile) usage is fairly common in Nixpkgs, and its conflict with `__structuredAttrs` isn't explicitly called out by the upstream nix docs, other than:

> This obviates the need for [`passAsFile`](https://nix.dev/manual/nix/2.34/language/advanced-attributes.html#adv-attr-passAsFile) since JSON files have no size restrictions, unlike process environments.

If any specific point becomes contentions, I'm happy for it to be deferred to a future PR.
