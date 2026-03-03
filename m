From: "ibizaman" <ibizaman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Contract for files containing secrets
Date: Tue, 03 Mar 2026 21:37:38 +0000
Message-ID: <495303.c3993692594@nixpkgs.nixlore.dev>
In-Reply-To: <495303@nixpkgs.nixlore.dev>
References: <495303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495303#issuecomment-3993692594
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  that inlined secret logic currently looks duplicated, so i added a comment on deduplicating this - but this is looking kinda clean already i think.

Just to reiterate my [other comment](https://github.com/NixOS/nixpkgs/pull/495303#discussion_r2880460238), that was on purpose to focus on the contract itself.

> LoadCredentials

If I'm not mistaken, if the service/module uses LoadCredentials, then this contract "simplifies" by setting owner and group to `root` and mode as `0400`. So the contract consumer (stash here) would set those as defaults.

> the impact of distributed set-ups on contract design

I do believe contracts enable this. I'm not sure how to best pass information across nodes and I don't think contracts will solve that, but what contracts do is allow to create providers as one see fit without needing upstream modifications.

> Secret generation

Similarly, I don't think contracts will solve that directly. Something that would help is a way to catalog all consumers of a particular contract. This would be very nice for documentation too. I'm not sure how to do that cleverly without recursing in all options.

> i gotta say i would regard secrets as maybe not the easiest topic out there in that sense.

I agree but as long as the PR/contract is one step in the correct direction and does not hinder any future goals, I'd say it's good enough.
