From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nuspell: build man pages in separate derivation
Date: Wed, 27 Aug 2025 16:29:03 +0000
Message-ID: <437567.c3228915589@nixpkgs.nixlore.dev>
In-Reply-To: <437567@nixpkgs.nixlore.dev>
References: <437567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437567#issuecomment-3228915589
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should (also) be a separate package, compare e.g. `clang-man-pages`.

I think less Haskell rebuilds is better for everyone involved, but I'm not sure whether I like this change.

1. Abusing the fact that nothing actually checks whether an attribute is an output or a passthru attribute is pretty hacky and we shouldn't be relying on this, I think. It _is_ pretty neat, but again, not something we should be doing in Nixpkgs, I feel.
2. The other question is, of course, whether this is “enough” to justify splitting up a package into multiple parts.

Note that this is not an isolated issue. Maybe we should be thinking of a clean way to split documentation into separate derivations where possible without making this more confusing for users as a Nixpkgs wide convention – instead of relying on outputs which just reduces download size.
