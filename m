From: "balsoft" <balsoft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: First-class GitHub team support for review requests
Date: Thu, 02 Oct 2025 11:49:57 +0000
Message-ID: <447514.c3360801658@nixpkgs.nixlore.dev>
In-Reply-To: <447514@nixpkgs.nixlore.dev>
References: <447514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/447514#issuecomment-3360801658
X-GitHub-Login: balsoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This can be used for non-company teams well.

Agreed, that's why we're pushing for this (I'm a Tweager too for context) instead of just adding a single catch-all bot user as a maintainer and then writing some internal automation to dish out review requests to individual Tweagers.

> Re-implementing the special GitHub features for reviews in our code, without a requirement for GitHub teams.

This would probably work for our use-case, as I've mentioned above, but it would entail quite a lot of extra technical work if we decide to fit it in the existing `request-review` system. To implement even simple round-robin assignments, we're stuck either keeping our own state of who was requested for review on behalf of a team last, or performing a whole bunch of GitHub API queries to figure it out statelessly. Both of those solutions are not trivial to implement and are somewhat fragile.

> Support either githubTeams = [ ... ] or members = ..., but not both. Still a single source of truth, but no requirement to create GitHub teams.

Personally I think this is a good compromise. I haven't investigated this, but I feel like fixing repology would not be too difficult. Worst case we could keep a daily-updated map of `package -> maintainers from GH teams` somewhere separate and just let repology pull that in, this can be done with a single graphql request.

> Support both, as we do right now, but manage one list via the other list - for example auto-sync the team-list file to GitHub, or the other way around.

The first option (team-list -> GitHub) is also fine by me but requires careful consideration in terms of access. This would give Nixpkgs committers the power to add or remove people from teams. I don't know whether the teams currently have any special rights, but if they do this is a bit of a problem. Another consideration is that this would make some teams on GitHub managed automatically, while others would still be managed manually, and this can cause confusion when you want to get added to a team. This can be resolved with documentation, of course.

> The last option poses the additional challenge of whether to ping additional members in members, who are not in the github team, too - or not.

I think we would have to ping them then, yes. Otherwise the `members` field would be useless in that scenario.

> We should treat this as a separate issue to deal with. I don't think the hash stuff is going to work nicely, because that will be what shows up in review requests, too. 

I think that's fine? The team is just an instrument to help a group of people deal with the workload better. It can be a completely arbitrary group of people, not necessarily related to a company, and so from my perspective it is ok to give the team an arbitrary name. I can see that the hash might be confusing to people at first, but once again it can be resolved with proper documentation (i.e. an announcement and team descriptions).

After all, individual contributors are not required to have a descriptive handle of any kind, you can make your username by base64-ing `/dev/random`. I can't see why not let teams do the same.

> There is a general question to be asked, though, whether we want company teams at all. From my own perspective, dealing with company teams was, so far, always negative: In reality one of the members of the team is active and maintaining packages - and most other members are just sitting idle, but not really doing anyone. Now, that might not be true for every company, but a company team, by definition, has a much higher chance of ending up like this: Members are not subscribed to the team because of interest in maintaining certain packages, but because of belonging to that company.

This is a fair question, I have also experienced similar problems in the past. We're actually hoping that the round-robin (or "equal-load") assignments will help with this issue.

If everyone on the team gets pinged for everything that the team maintains, "notification fatigue" can quickly set in, most people on the team get into the habit of ignoring the notification and letting "someone else" deal with it. This leads to the situation you've described, where the most active member of the team gets increasingly more workload pushed onto them, eventually becoming the only active member.

If you only get pinged for a few PRs a month, it's much easier to deal with; and, if you know that you're the only person on the team who got pinged and there's no-one else who will look at it, there's a lot more pressure (in a good way) to review the PR yourself.

> Also, there is a certain other risk. What if Anduril suddenly wants to create a team in team-list.nix? We have multiple people working there in the community, so this is not unthinkable. But this would immediately be a big controversy - other people would certainly feel uncomfortable having a review request for an anduril team in their PRs.

I can see that this can be controversial.

Personally I'm let's say "not a fan" of Anduril, but I think if we embrace the hashed-name idea it doesn't change the status quo in any way, and I'd be fine with it personally. Anduril's employees are already participating in the community, there's no reason to not allow them to make a team to spread the workload better.

Ultimately it can be handled by either the Nixpkgs core team or the SC on a case-by-case basis, just as we do with sponsoring and discourse job posts already. Maybe we could have a mixed system, where the already-approved and paying sponsors get a team with their company name, and anyone else can make an opaquely-named team with arbitrary members.

> There is an argument to be made to just keep Nixpkgs-the-code, clean of these commercial influences entirely. I'm not sure whether can achieve this ideal for practical reasons, but I feel like we should explore the solution space on the technical side entirely first, to have a better idea of whether we need to compromise here.

I can also sympathize with this. I feel like for this we should gather more community feedback - is it more important to have Nixpkgs be a strictly community affair, or let the commercial interests be more organized and efficient in helping the project.
