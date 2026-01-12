From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Triage teams with external membership criteria
Date: Mon, 12 Jan 2026 13:15:15 +0000
Message-ID: <478780.c3738499898@nixpkgs.nixlore.dev>
In-Reply-To: <478780@nixpkgs.nixlore.dev>
References: <478780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/478780#issuecomment-3738499898
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Could you define "external criteria" here, because I don't see the difference between internal and external? We can of course maintain list of members per each package we maintain, but that will only cause maintenance overhead for those reviewing PRs. I'm confused about the effect here, I only see it as more work for everyone.
> 
> Just to clarify some more – the principle here is that maintainers should participate in Nixpkgs as individuals (potentially with corporate funding for their maintenance activity), and teams should organize around areas of interest within Nixpkgs rather than affiliation outside of Nixpkgs. This matches the model used in other large projects like Linux and Rust, which have corporate backing for maintainers who participate in an individual basis in teams organized around specific expertise.
> 
> So the typical “corporate team” – where membership is open only to employees, and the team is listed as maintainers of any package that company is interested in – is an example of a team with external membership criteria. If we compare `lib.teams.jetbrains` and `lib.teams.cachix`:
> 
> * `lib.teams.jetbrains` is a team open to all Nixpkgs maintainers. JetBrains employees may participate in the team, but there’s no restriction. It maintains JetBrains‐related packages. The team may take maintenance responsibility for packages that our JetBrains packages rely on, but wouldn’t be listed on unrelated packages just because JetBrains relies on them as a company. (I don’t think JetBrains actually uses Nix at all; this is just an example.)
> * `lib.teams.cachix` is a team open only to Cachix employees. It maintains packages Cachix invests in maintaining. These packages could be unrelated to the Cachix/devenv packages we have in Nixpkgs – for instance, if `lib.teams.cachix` was listed as a maintainer for packages used only in Cachix’s internal infrastructure.
> 
> The idea is that `lib.teams.X` should be a team _for maintaining X‐related things in Nixpkgs_, rather than a team _of X‐affiliated maintainers_. The distinction here is about the team’s scope and membership criteria, rather than the member list. So in the case of Cachix, assigning the members as maintainers individually and dissolving the Nixpkgs team is one option, but we could also keep the team with the exact same members, but change the scope and membership criteria:
> 
> * `lib.teams.cachix` is a team open to all Nixpkgs maintainers. Cachix employees may participate in the team, but there’s no restriction. It maintains Cachix/devenv‐related packages. The team may take maintenance responsibility for packages that our Cachix/devenv packages rely on, but wouldn’t be listed on unrelated packages just because Cachix relies on them as a company.
> 
> Then, if there are any remaining packages that Cachix funds maintenance of but that aren’t related to the Cachix packages we have in Nixpkgs, the employees can be reassigned to those packages as individuals, or establish or join teams related to those packages. The difference is that now non‐employees interested in our Cachix/devenv packaging would be eligible to join the team too; the decision of who maintains what would be internal to Nixpkgs, and based around consensus of the people who do the work in a specific area.
> 
> We absolutely welcome companies funding employees to participate in Nixpkgs maintenance work, but believe that it doesn’t make sense to grant or revoke package maintainer status based on external affiliation such as employment. Since this distinction doesn’t apply just to corporate teams – it would apply just as much to, say, a `lib.teams.qt-kde` only open to KDE developers – “external membership criteria” was the best term we could come up with, although I grant that it is not super clear :)
> 
> Quoting our decision:
> 
> > In accordance with these principles, we think that it makes sense for participation in Nixpkgs to be on an individual basis, and for Nixpkgs maintainer status, team membership, and package maintainer lists to be decisions internal to Nixpkgs itself. The role of organizations is then to support the work done by these individuals and the project more widely, rather than being a direct participant in the processes or making decisions about membership.
> > […]
> > We are careful to distinguish, here, between maintainer teams focusing on software produced by a corporation, and maintainer teams focused on software used by a corporation; we think the former make much more sense, as they are similar to other teams in being defined by the focus of their maintenance and having open membership, even if their members happen to currently overlap with employees of that corporation (although in general, we also think it is best for downstream packages to not be maintained solely by their upstream maintainers). For clarity, we also do not think this is specific to for‐profit corporations, and though we speak of “corporate teams” here, we believe the same arguments apply equally to teams defined by membership in non‐profit organizations, or even participation in a FOSS project – the distinction is whether the team is internal to Nixpkgs, or has membership dependent on some criteria external to Nixpkgs maintenance decisions.
> 
> I’ve put up [#479060](https://github.com/NixOS/nixpkgs/pull/479060) to clarify the wording of the documentation for teams in line with these principles.

I feel like these changes are forced upon us without any discussions first. That's seems to be a recurring pattern.

The second issue is that it's not defined what a maintainer really means in terms of nixpkgs. The responsibilities that come with that.

The third issue with "closed teams" consensus is not clear to me as well, anyone can add themselves to be maintainer of a package on top of the team. 

The fourth issue: Cachix team is open, I just don't see in practice anyone signing up for maintaining our code. What's the issue we're trying to solve here? I'm grateful to anyone outside of Cachix to maintain our packages, but why would anyone be interested in the same package set?

Teams are groups of people that have the same shared interested in maintaining software. Let's define what it means to enter/exit a team, what a maintainer is and then let people decide what teams they force and if they do their responsability.
