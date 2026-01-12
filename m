From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Triage teams with external membership criteria
Date: Mon, 12 Jan 2026 19:21:13 +0000
Message-ID: <478780.c3740127960@nixpkgs.nixlore.dev>
In-Reply-To: <478780@nixpkgs.nixlore.dev>
References: <478780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/478780#issuecomment-3740127960
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000

> I can follow what you both mean above and that mixing teams of interested and affiliation creates confusion but
> 
> > believe that it doesn’t make sense to grant or revoke package maintainer status based on external affiliation such as employment.
> 
> I cannot follow with that. I am right now absolutely sure that if I would either quit my job or leave the C3D2 that I immediately would throw package maintenance for some things overboard because the sole reason why I needed that package would drop out of my life and most likely also my testing ground for updates and changes. With this change it just got harder to keep track of this and I am actually thinking to add comments to the meta.maintainers entry to immediately know why I maintain some stuff.

Right, of course it’s totally expected that people will only be interested in maintaining packages with a specific reason, and that people leaving an organization will often want to drop maintenance. However, we think that should be the decision of the individual maintainer, rather than happening by default as they lose eligibility to be in a closed team – and conversely, as it’s natural for people to specialize their maintenance even within one organization, we don’t think it makes sense to automatically *add* maintainers to a wide variety of packages based solely on affiliation, especially as the capabilities of the merge bot are expanded.

Comments by the maintainer entries make perfect sense to me – we already see that in some places where people are listed as maintainers just to deal with specific areas of a package. Another potential option for people who want a clean delineation is separate work GitHub accounts as mentioned in https://github.com/NixOS/nixpkgs/pull/478870#issuecomment-3734345020, although I haven’t thought through the full implications there (e.g. voter eligibility?).

@domenkozar

> I feel like these changes are forced upon us without any discussions first. That's seems to be a recurring pattern.

We were asked to review this matter in https://github.com/NixOS/org/issues/220 for the case of a Tweag team, after there had been existing discussion in https://github.com/NixOS/nixpkgs/issues/447514 with no clear consensus. We always prefer to let decisions happen locally and on a consensus basis where possible, and always take community feedback into account, but ultimately our role is to ensure that clear policy decisions can be made even if complete agreement isn’t possible, rather than stalling out or leaving the situation ambiguous.

We’ve seen that pitfall before with the RFC process. Reforming decision‐making processes to incorporate community feedback and foster consensus whenever possible while avoiding deadlock and burnout has been an [announced priority of ours](https://discourse.nixos.org/t/nixpkgs-core-team-update-2025-10-10/70730#p-234761-mediumterm-goals-4), but [more urgent matters](https://discourse.nixos.org/t/nixpkgs-core-team-update-2025-11-30-github-scaling-issues/72709) have been taking up our time lately :)

We’re always open to feedback and to reviewing decisions if new considerations come up, and I’d be happy to hear about ways to better publicize these things without spamming everyone. I agree that this matter is one where a clear comment period may have been beneficial; we’re still calibrating the balance between ensuring clear decisions get made in a timely manner and making sure we gather as much useful input as possible beforehand.

We did announce this decision in our [most recent update](https://discourse.nixos.org/t/nixpkgs-core-team-update-2025-12-20/73494) and received a uniformly positive response, although I appreciate that the timing with the holiday period is unfortunate in this case, especially when it largely affects corporate teams. We certainly don’t want to make non‐urgent judgement calls without trying to achieve consensus first or override it by fiat, and I don’t think there’s been any case of us making decisions like these without there having already been discussion ending in disagreement, but if you feel differently we’re open to discussing any concerns.

> The second issue is that it's not defined what a maintainer really means in terms of nixpkgs. The responsibilities that come with that.

We do have [documentation on this](https://github.com/NixOS/nixpkgs/tree/61eab513fd94c7f421fb04a634d6c3eb352b4a7f/maintainers#definition-and-role-of-the-maintainer), both for responsibility and authority, although I agree that it doesn’t perfectly track reality and could likely use some revision.

> The third issue with "closed teams" consensus is not clear to me as well, anyone can add themselves to be maintainer of a package on top of the team.

Of course – but in the case where an organized team of shared maintainers for a set of related packages is warranted, it doesn’t make sense to have some maintainers be second class and not able to participate fully because of an affiliation requirement, e.g. by being omitted from pings of the linked GitHub team or feature freeze notifications.

> The fourth issue: Cachix team is open, I just don't see in practice anyone signing up for maintaining our code. What's the issue we're trying to solve here? I'm grateful to anyone outside of Cachix to maintain our packages, but why would anyone be interested in the same package set?

I think anyone who relies on the Cachix and devenv packages might potentially be interested! It’s very rare in Nixpkgs for packages to be maintained exclusively by the upstream vendors in general, so I’d say the potential reasons are the same reasons anyone maintains anything. `lib.teams.qt-kde` doesn’t consist of members of KDE e.V. or upstream KDE developers, and `lib.teams.jetbrains` isn’t composed of JetBrains employees, but they still maintain packages for software produced by those entities. There’s no problem with having upstream involvement in package maintenance, of course, but it‘s certainly not the main reason people participate in Nixpkgs.

We reviewed this matter in the context of an effort (not driven by us) to unify GitHub teams under `@NixOS/*` with maintainer teams in `lib.teams.*`, and a concern raised about the implication of a relationship of affiliation or endorsement between the NixOS project and companies if we have teams restricted to employees under our namespace. We listed some other issues we see with these teams in our [full decision](https://github.com/NixOS/org/issues/220#issuecomment-3678147410):

> A large factor we considered is the authority of package maintainers. It’s unclear whether a corporate team being listed on a package gives that corporation a say in decisions relating to it, or whether it is just shorthand for the individual employees who work on it. There is also the matter of the Nixpkgs merge bot, which means that adding a person to a team can give them privileges to merge certain changes to packages. For ordinary packages and area‐specific teams, additions and removals of people with this access are subject to the review of the relevant maintainers. In practice, the criteria for the merge bot are designed to minimize the risk here, but they are still restricted to package maintainers for a reason. We feel that granting or removing merge rights or other non‐technical package maintainer authority based on employment status makes little sense.
>
> We also feel that corporate maintainer teams haven’t seemed to work too well in practice; while it is natural for companies relying on Nixpkgs to have an interest in maintaining things that are relevant to them, it is also natural for different employees to have different areas of focus, and anecdotally we have not found corporate maintainer teams to be as responsive as we’d hope for on the whole.

In terms of the Cachix team being open, we made our triage judgement based on the name being listed as “Cachix employees”, a scope implying it represents the company, and a comment requiring verification from existing employees:

https://github.com/NixOS/nixpkgs/blob/bf09af597b4043bae523a5753530bc942e523979/maintainers/team-list.nix#L157-L165

Obviously it wouldn’t make sense to add a non‐employee to such a team, and our [current documentation](https://github.com/NixOS/nixpkgs/tree/61eab513fd94c7f421fb04a634d6c3eb352b4a7f/maintainers#maintainer-teams) is very explicit that this must be enforced:

> Teams are allowed to define their own rules about membership.
>
> For example, some teams will represent a business or other group which wants to carefully track its members.
> Other teams may be very open about who can join, and allow anybody to participate.
>
> When reviewing changes to a team, read the team's scope and the context around the member list for indications about the team's membership policy.
>
> In any case, request reviews from the existing team members.
> If the team lists no specific membership policy, feel free to merge changes to the team after giving the existing members a few days to respond.
>
> > [!IMPORTANT]
> > If a team says it is a closed group, do not merge additions to the team without an approval by at least one existing member.

Our triage here might not be perfect and we can’t be sure of the intent for each team – that’s why we’re pinging members to find the best way forward for each team. If `lib.teams.cachix` is intended to be open, then that would fall under one of our suggested solutions:

> * Clarify that the team is dedicated to maintenance of software maintained upstream by a certain organization, but is open to all contributors. For example, `lib.teams.jetbrains` and `lib.teams.qt-kde` handle maintenance of JetBrains IDEs and KDE software, but have no expectation that members are affiliated with those organizations, even though some may be.

In this case, since it looks like all the packages the Cachix team is listed on are already directly related to Cachix/devenv, that could look something like this – which would be totally fine, and make it clear that the team is oriented around topic rather than affiliation:

```nix
  cachix = {
    members = [
      domenkozar
      sandydoo
    ];
    scope = "Maintain Cachix and related packages.";
    shortName = "Cachix";
  };
```

> Teams are groups of people that have the same shared interested in maintaining software. Let's define what it means to enter/exit a team, what a maintainer is and then let people decide what teams they force and if they do their responsability.

Absolutely! What it means to join and leave a team is exactly the matter at hand here, and https://github.com/NixOS/nixpkgs/pull/479060 should help define that in a way that avoids the problems of the previous status quo. The existing documentation in this area could use improvement too, for sure, but I think it does a reasonable job at outlining the basic expectations for maintainers and teams.

Ultimately, this is bringing the team structure in line with how most teams in Nixpkgs and other FOSS projects already work – we don’t see explicit corporate teams being given maintenance responsibility and authority in other large projects like [Linux](https://www.kernel.org/doc/html/v6.18/process/maintainers.html) and [LLVM](https://github.com/llvm/llvm-project/blob/llvmorg-21.1.8/llvm/Maintainers.md), despite many maintainers in those projects maintaining areas related to their employer as part of their job, and I’m not aware of any precedent for teams oriented around affiliation rather than topic in other distributions either (e.g. [Debian](https://wiki.debian.org/Teams), Fedora ([subprojects](https://fedoraproject.org/wiki/Subprojects) and [special interest groups](https://fedoraproject.org/wiki/Category:SIGs)), [openSUSE](https://en.opensuse.org/Portal:Teams), [Ubuntu](https://documentation.ubuntu.com/project/community/teams/ubuntu-teams/), [FreeBSD](https://wiki.freebsd.org/Ports/Teams)).

Of course, we don’t necessarily do things the same as other projects in Nixpkgs – but the most active teams in Nixpkgs are already structured in this manner, and it’s what fits best with our written [project values](https://nixos.org/governance/#community-values-values), development processes, and general approach to maintainer authority and code ownership.
