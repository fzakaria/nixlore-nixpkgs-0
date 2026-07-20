From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitMinimal: disable yet another flaky test
Date: Mon, 20 Jul 2026 18:18:47 +0000
Message-ID: <542558.c5025660268@nixpkgs.nixlore.dev>
In-Reply-To: <542558@nixpkgs.nixlore.dev>
References: <542558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542558#issuecomment-5025660268
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Is this failing on Hydra or somewhere else?
> 
> Somewhere else with ZFS and layering of cgroups on top. I cannot dig you up more debugging infos without investing way to much time into that.

Okay, in that case, I don't think this PR is the right approach.

The test script is there for a reason, and we're running it for a reason. If it's failing, I assume it's also failing for a reason. If our first response to a failing subtest is to disable the entire test script that contains it, it seems like there's not much point running the test suite at all.

If we're going to remove the protection this test provides from everyone who consumes Nixpkgs, I want that to be a deliberate decision from considering the costs and benefits. We can't do that without understanding more about what's causing the failure.

If this problem is specific to one unusual build environment and (for whatever reason) we can't understand why it's a problem there, I think the correct solution is for whoever needs to build in that environment to disable the test locally, not to remove the protections for everyone who uses Nixpkgs.

I'm aware this isn't the attitude taken previously: there's a bunch of tests that have been disabled for presumably-similar reasons. On that basis I'm not going to close this, and instead invite the other maintainers to opine: @wmertens @kashw2 @philiptaron @zivarah.

(Working through the tests that have been disabled, and either better documenting why it's reasonable to disable the test, or fixing/re-enabling it is on my to-do list. Although admittedly sufficiently far down that I have no idea if I'll ever actually get to it...).
