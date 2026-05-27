From: "zinzilulo" <zinzilulo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper, gcc, gnat, gnat-bootstrap: fix GCC 13 and GNAT 13/14/15 builds on darwin
Date: Wed, 27 May 2026 21:48:51 +0000
Message-ID: <522847.c4558937757@nixpkgs.nixlore.dev>
In-Reply-To: <522847@nixpkgs.nixlore.dev>
References: <522847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522847#issuecomment-4558937757
X-GitHub-Login: zinzilulo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > Update: I have successfully built GNAT 13 on aarch64-darwin; the fix should also apply to x86_64-darwin. There is an ABI mismatch between the bootstrap GCC (AlireGNAT 13.2.0-2) and our source tree (Iains 13.4.0-darwin-r0), requiring patches to allow compilation. As a result, the build output may diverge from what upstream produces.
> > 
> > 
> > Thank you so much for looking into this. Only one last thing I have is asking if you can add a blurb to the gnat 13 nested ptr patch explaining why it is needed, and where the differences come from. Everything else looks amazing and with that I should be able to approve it.
> > For adding the blurb, one good way would be committing it and `git format-patch` the commit into a file. Gives you all the changes and everything like one would expect in the lkml or similar.
> 
> Hi, I have updated the patch.
> 
> Edit: My bad, will fix shortly.

I have done some testing on 481208b with both native GNAT/GCC and cross GCC builds on aarch64-darwin and aarch64-linux. Everything looks good, and we should be ready to merge.
