From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing Documentation: process for dropping package that is a frequently-used dependency
Date: Fri, 07 Aug 2026 10:32:16 +0000
Message-ID: <548704.c5215908417@nixpkgs.nixlore.dev>
In-Reply-To: <548704@nixpkgs.nixlore.dev>
References: <548704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/548704#issuecomment-5215908417
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I was maintainer of several GTK themes.

Usually you maintain only what you actively use yourself so you spot issues as they arise. I very much doubt you actually use multiple themes at once. Maybe removing what you don't use (and where it is unclear whether there is *any* users left) is fine?

> But currently I don't have time at all to do that for the next months.

I fail to see how keeping some tracking issue open or sending a warning to users would have fixed this. We want to remove gtk2 for 26.11, *we do not have several months time to spare*. Again, maybe remove your maintainership for what you don't actually care about / don't have the capacity to maintain?

> if noone takes care of them, those GTK themes will remain unavailable

Yes, it does mean that, and i fail to see a problem. If noone steps up, not even the listed maintainer, we shouldn't keep them around. There is a cost to every package we have, friction on every change to something else. Removing stuff is a good thing.

> end-users NixOS systems based on them broken.

Not really. It'll throw an eval error and refuse to continue, but the system will keep working (on the old generation), there is no loss of data or anything.  And even if someone notices the removal of some theme on 26.11 update, a revert of a drop is by definition non-breaking and can be backported. Given the breaks are trivial to fix, backportable, visual-only, with no loss of data or anything, this really seems fine to me.

> maintainers [...] cannot spend too much time on rolling back the process they [mweinelt] broke

I'd rather individual maintainers spend some time each than the very few people actually doing cleanup work being forced to do menial chores for every cleanup.
