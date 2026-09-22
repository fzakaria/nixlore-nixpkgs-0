From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teams/gaming: init
Date: Tue, 22 Sep 2026 16:10:58 +0000
Message-ID: <565441.c5779876717@nixpkgs.nixlore.dev>
In-Reply-To: <565441@nixpkgs.nixlore.dev>
References: <565441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565441#issuecomment-5779876717
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree with Keenan that adding `meta.teams` to all packages is impractical. I'm honestly still on the fence about which ones we should add it to, or if we should skip it entirely.

Highly stable packages like `freedink` (which is why I used it as an example) are incredibly maintenance-friendly. I've never been pinged about it, but being listed means I'll at least get notified if an issue ever does pop up.

Right now, this team is shaping up to function similarly to the `darwin-maintainers` team: they skip `meta.teams` and mostly rely on ad-hoc team pings. The downside is that there's very little documentation about the team's existence, so contributors who actually pings the team are limited.

Like Victor, I heavily filter my GitHub emails, but I totally get that the sheer volume can be overwhelming for people who don't want to rely on strict email filters.

Moving forward, I think we should rely on external tools for package monitoring (tracking build failures, outdated packages, and issues/PRs. Maybe GitHub Projects feature too?). Any notifications from that automation should be strictly opt-in.

> One on my radar is exult, which is drastically unmaintained and missing tons of features compared to the flatpak version. Stuff like that should be what this team addresses. We should probably get a lay of the land of what's already out there and how much of it is not in an ideal state.

Completely agree. I'll put some thought into how we can automate getting the "lay of the land." That way, contributors with free time can easily browse and pick up what they actually find interesting to work on, or just wait for a team ping.

Edit: By using Repology categories, we can actually filter games and gaming related categories in Nixpkgs: https://repology.amdmi3.ru/projects/a/?category=games&inrepo=nix_unstable

This is a reasonable workaround until we have proper `meta.categories` support.
