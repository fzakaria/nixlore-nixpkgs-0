From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish: avoid replacing "awk" in store paths
Date: Sun, 30 Aug 2026 13:53:10 +0000
Message-ID: <557806.c5469089287@nixpkgs.nixlore.dev>
In-Reply-To: <557806@nixpkgs.nixlore.dev>
References: <557806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557806#issuecomment-5469089287
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You could also reorder the substitutions to do the awk replacement before grep, and that would achieve the same as 'awk '.

I've never looked at these substitutions before, but they actually have some bad side effects. For example this substitution completely breaks completion for awk itself.

I don't think there is a good substitution for awk. We should either wrap fish, or let it fail for people who don't have awk installed. I'm not quite sure what the behavior for the latter is, but I suspect it's not pretty.

There's also some stale and unnecessary substitutions. e.g. the getent replacement doesn't actually do anything.

I'm ok with merging this for now to unbreak fish. I'll be working on a more comprehensive update though.
