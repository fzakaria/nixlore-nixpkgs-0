From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] switch-to-configuration-ng: stop removed drop-in template instances
Date: Wed, 29 Apr 2026 08:36:26 +0000
Message-ID: <512360.c4342090621@nixpkgs.nixlore.dev>
In-Reply-To: <512360@nixpkgs.nixlore.dev>
References: <512360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512360#issuecomment-4342090621
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > > I figured switchTest had a bit too much going on, and a separate test made testing iterations much quicker.
> > > 
> > > 
> > > Totally agree, it's a pain to iterate on. It does however block the unstable channel, which is nice to have. I think we should refactor that test at some point to be less intensive to evaluate, and include the test here
> > 
> > 
> > Ideally we would be able to address individual subtests when working on a feature, and still have an attr that combines them all that we can use as a channel blocker or when testing a PR. I think some tests already work like that.
> 
> That sounds cool, do you know which ones do that? I'm interested to check it out

We get this for free if we break up the test into multiple independent VM tests instead of one massive test with many specialisations. Look for instance at `nixosTests.systemd-boot`. That attr is an attrset of tests, and you can either run them all, because nix automatically recurses into the attrset, or run only specific subtests.
