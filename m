From: "tie-ling" <tie-ling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ups: ups-killpower add logging, fix command permission
Date: Sat, 11 Oct 2025 00:05:02 +0000
Message-ID: <450541.c3392624393@nixpkgs.nixlore.dev>
In-Reply-To: <450541@nixpkgs.nixlore.dev>
References: <450541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450541#issuecomment-3392624393
X-GitHub-Login: tie-ling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm concerned about the Before=umount.target setting -- won't that risk the UPS removing power before the filesystems have unmounted?
>  But I'm fine with dropping logging if I gain filesystem corruption safety.

In the book,  this issue is addressed by setting an adequate offdelay directive.

I think a 5min delay should be sufficient.  Most services will need less than 300s to stop or timeout.

I have copied the quote verbatim from the book into the wiki: https://wiki.nixos.org/wiki/UPS

> >  There is a danger that the system will take longer than the default 20 seconds to shut down.  If that were to happen, the UPS shutdown would provoke a brutal system crash.  We adjust offdelay, to solve this issue.

> Looking at the context of the recommendation, it seems to be for storing logs from the killpower service?

I think so.  I find the logs from killpower service to be quite helpful. Indeed without it I would not know there is a permission issue needing `-u root`.
 
> About the permission and slice issues; I wonder when this broke / was changed, because I'm pretty sure I tested this in NixOS 25.05 or the release before that. Oh well :-)

Now I think the Slice option might not be an issue and can be added back.

What happened during testing: I see no logs, I see UPS did not shutdown.  Because there were no logs, I thought the killpower service did not run.  I didn't consider the scenario that the logs are not written to disk.

After using umount.target and removing Slice=, I see logs telling me that upsdrvctl lacks permissions.  Therefore I added `-u root`.  

Now UPS cuts power to computer after $offdelay seconds have elapsed.  After $ondelay seconds, UPS reconnects power to the computer, and Restore Power on AC BIOS option does its job.

Previously, without `-u root`, the UPS stays on all the time, while draining battery power very slowly.  Draining battery too much is also bad for battery itself.  The computer/server also does not turn on as intended, resulting in significant downtime.

> You're also removing After=shutdown.target, which I'm also not comfortable with merging at this time.

As described above, I did not test whether it will work with After=shutdown.target added.  I think we can keep it at the moment.

>  I worry that this gives systemd too much freedom and it might start the killpower service too early in the shutdown process. The ConfigExample book doesn't even mention `shutdown.target`, which seems odd to me. 

> How trustworthy is the book in this area?

I don't know.  I'm completely new to UPS and NUT.  I only saw it recommended on the NUT documentation page.

https://networkupstools.org/documentation.html

Section NUT Configuration Examples book maintained by Roger Price.
