From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CI: block PRs targeting master which have too many rebuilds
Date: Tue, 02 Sep 2025 20:56:39 +0000
Message-ID: <439634.c3246766986@nixpkgs.nixlore.dev>
In-Reply-To: <439634@nixpkgs.nixlore.dev>
References: <439634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/439634#issuecomment-3246766986
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the `merge_group` event context doesn't have any info about the PRs. So these would have to be looked up via the commits in question. It's hard to tell in advance whether that will work... or whether it will result in another "GitHub 🤦" moment.

Just to share a slight anecdote: I regularly use GitHub's repo search and/or issue/pr search to lookup PRs by SHA hash.

This works reasonably well, most of the time:
- It is possible to get false positives; e.g. when an unrelated PR _references_ the commit SHA I'm searching for.
- I vaguely recall occasionally not getting a match. Maybe for squash/rebase-merged PRs?

If I do it via the search UIs, then it must be possible via the search APIs. Idk how badly this would eat into ratelimits, but at least search endpoints have their own dedicated ratelimit reservoir.
