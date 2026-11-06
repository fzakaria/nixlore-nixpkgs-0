From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: Git v3 breaking changes planning
Date: Fri, 06 Nov 2026 16:59:47 +0000
Message-ID: <567918.c6690507316@nixpkgs.nixlore.dev>
In-Reply-To: <567918@nixpkgs.nixlore.dev>
References: <567918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/567918#issuecomment-6690507316
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@clakoclast Good shout.

I've just done some testing, and I think there's a bug in upstream Git: I'd have expected `git init` without explicit config to default to sha256, but it's currently defaulting to sha1. [I've reported that upstream](https://lore.kernel.org/git/CA+kUOampvjU3=VK3VGhYw2L5-E+LBsk=Q0UrAxhhR7hC5SUdJg@mail.gmail.com/T/#u). But, at least based on the current behaviour, the concern in your final paragraph doesn't affect us.

I've raised #584087 for the fact that we don't currently support fetching sha256-based repositories. That doesn't block Git v3 being merged into Nixpkgs: based on the current behaviour it seems we'll continue to be able to fetch sha1 repositories using the current code, so nothing that currently works would be broken. However, once v3 lands, I expect we'll start to see sha256-based repositories in the wild, and we'll need to be able to fetch them.
