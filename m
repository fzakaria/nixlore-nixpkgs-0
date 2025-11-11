From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] First-class GitHub team reviews (reverted)
Date: Tue, 11 Nov 2025 02:02:45 +0000
Message-ID: <456481.c3514662725@nixpkgs.nixlore.dev>
In-Reply-To: <456481@nixpkgs.nixlore.dev>
References: <456481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456481#issuecomment-3514662725
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Of course not a fan of having to rewrite this again, but I gave it a try now, though not yet tested, early review welcome. Regarding your planned owner-mapping on the target branch idea, I'm pretty sure it doesn't conflict with anything going on here.

> Thus, I think, the requirement to have GitHub teams and Nixpkgs maintainer teams in sync actually vanishes.

Nah that's still needed. Before this PR, individual team members reviews were requested based on `meta.maintainers`, which was populated with all members from `meta.teams`. This PR will switch it to request team reviews based on `meta.teams` directly. The sync was needed for this switch to not suddenly include more/less reviewers because of a `lib.teams`/GitHub team mismatch. And the same for when current `lib.teams`-only teams want to use a GitHub team in the future.
