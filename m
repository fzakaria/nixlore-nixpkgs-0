From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fetchurl, fetchgit: use `__structuredAttrs = true` and pass `curlOptsList` and `sparseCheckout` as lists
Date: Sat, 13 Dec 2025 15:40:06 +0000
Message-ID: <464475.c3649550896@nixpkgs.nixlore.dev>
In-Reply-To: <464475@nixpkgs.nixlore.dev>
References: <464475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464475#issuecomment-3649550896
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Perhaps we should revert this commit first.

If a fix isn't immediately obvious then yes, we should revert for now. If we think we'll have a fix today, then I'm happy to hold off on reverting.

I suspect the certificate flags may be being defined somewhere in a way that assumes `__structuredAttrs = false`?

Personally I'd like to see a regression test added for "empty hash" FODs, so that we can know this is fixed and feel more confident about it not breaking again in the future.
