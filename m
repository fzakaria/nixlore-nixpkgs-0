From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] lib.teams: Sync from GitHub (members/shortName/scope)
Date: Sat, 01 Nov 2025 00:22:14 +0000
Message-ID: <450864.c3475288317@nixpkgs.nixlore.dev>
In-Reply-To: <450864@nixpkgs.nixlore.dev>
References: <450864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450864#issuecomment-3475288317
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Where ~200 committers were able to make a call on an addition to a team or the removal of a maintainers before, this is (in some cases) now reduced to a few people only: Those marked as maintainers of the GitHub team, or org owners as fallback.

This is only a problem if we ignore how `lib.teams` should stay in sync with the linked GitHub team. Because before this change, you'd need _both_ a Nixpkgs committer _and_ a GitHub team maintainer to make a synchronised team change, whereas now you _only_ need a GitHub team maintainer.

> A lot of teams don't even have these maintainers.

As listed in https://github.com/NixOS/nixpkgs/issues/456365, there's just 5 real teams that don't have a maintainer. But this was also a problem before if we care about teams being in sync. Once this is addressed for those teams, we can introduce an assert that ensures all teams have at least one maintainer, so this would be detected in the weekly sync going forward.

A related problem (though also not introduced by this PR) is that just having a GitHub team maintainer doesn't mean they're actually maintaining the team in practice. For that I suggest creating an issue that explains how to reach out to team maintainers and to encourage commenting there if they're unresponsive, in which case a Nixpkgs core member / org owner can assign a new maintainer.

The only issue I see this PR affecting is the desire for currently `lib.teams`-only teams to have a synced GitHub team, which would change them from Nixpkgs committer-maintained to self-maintained. While you could see it as a bottleneck, I see it as a way of empowering non-committers to take ownership of and maintain teams independently, putting less unnecessary[^1] burden on Nixpkgs committers.

[^1]: These teams are unprivileged, Nixpkgs committers don't need to review changes.
