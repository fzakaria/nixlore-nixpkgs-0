From: "zinzilulo" <zinzilulo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport staging-26.05] cc-wrapper, gcc, gnat, gnat-bootstrap: fix GCC 13 and GNAT 13/14/15 builds on darwin
Date: Thu, 28 May 2026 16:07:21 +0000
Message-ID: <525192.c4565991228@nixpkgs.nixlore.dev>
In-Reply-To: <525192@nixpkgs.nixlore.dev>
References: <525192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525192#issuecomment-4565991228
X-GitHub-Login: zinzilulo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > > Ah, I just noted a regression with this patchset, gnat13 fails to build on linux platforms. The patch added to fix the trampoline abi for gnat13 only applies atop the iains darwin patches, not cleanly to the linux patchset. Will post a PR soon with these changes, but we likely can't merge this until that is merged into staging
> > > 
> > > 
> > > Sorry about the oversight. I’ve added a commit to check the target platform.
> > 
> > 
> > Since I don’t have access to x86_64 machines, could you help confirm that there are no other regressions on Linux and Darwin platforms?
> 
> For darwin, you can actually just pass `--option system x86_64-darwin`, and as long as you have rosetta installed, it'll just run the build as if you had an intel mac. However, if you could instead wait until #525243 hits staging, then you can `git cherry-pick -x` that commit and not cause issues. We want to avoid having commits that aren't in staging in the different stable staging branches as much as possible.
> 
> But yes, happy to confirm that nothing breaks eval when everything is up for it.

Glad it works, I'll close this PR then.
