From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ups: ups-killpower add logging, fix command permission
Date: Tue, 14 Oct 2025 18:08:15 +0000
Message-ID: <450541.c3403046266@nixpkgs.nixlore.dev>
In-Reply-To: <450541@nixpkgs.nixlore.dev>
References: <450541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450541#issuecomment-3403046266
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > upsdrvctl[63941]: Can't open /var/lib/nut/usbhid-ups-eaton3s: Permission denied
> > However, the UPS still shut down correctly
> 
> It was not the case on my computer. When `Permission denied` was shown, the UPS did not shutdown after invoking upsdrvctl.
> 
> > I also observed that upsdrv.service must be stopped before ups-killpower.service, or else this happens:
> > Can't claim USB device [0463:ffff]@0/0/0: Entity not found
> 
> Yes, I saw this message as well. But on my computer the UPS correctly shut down after offdelay seconds despite this message.

That's odd. I assume the above error is due to the process failing to talk to the UPS? How can killpower work without talking to the UPS?
 
> Could this `Entity not found` error related to the following NUT issue? [networkupstools/nut#2666](https://github.com/networkupstools/nut/issues/2666) (was fixed in a newer NUT version).
> 
> P.S. Yes, it is. It was fixed in PR [networkupstools/nut#2750](https://github.com/networkupstools/nut/pull/2750) titled: When starting a driver program to force UPS shutdown, kill off running siblings. We need to update NUT version to get this fix.

Related: https://github.com/NixOS/nixpkgs/pull/438573
 
> > upsdrv.service must be stopped before ups-killpower.service, ...,
> > I should note that my testing was done by manually running sudo systemctl start ups-killpower
> 
> I tested with `upsmon -c fsd` and `Can't claim USB device [0463:ffff]@0/0/0: Entity not found` still appears. The UPS does correctly shutdown despite `Entity not found`.

Weird.

> I think we should solve all errors that appears in ups-killpower.service, to prevent any undefined behavior occuring in the future.

Yes.

> https://github.com/NixOS/nixpkgs/pull/389216 This is another PR regarding the Slice= option, which seems to cause ups-killpower to not run at shutdown.

I came to the same conclusion myself, while "bisecting" each change in this PR. I plan to merge that PR when CI is happy. Then we can build on top of that.
