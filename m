From: "azban" <azban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pihole-ftl: fix setup script to add allow and block lists
Date: Wed, 18 Mar 2026 23:08:42 +0000
Message-ID: <501100.c4086173640@nixpkgs.nixlore.dev>
In-Reply-To: <501100@nixpkgs.nixlore.dev>
References: <501100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501100#issuecomment-4086173640
X-GitHub-Login: azban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One thought: create gravity.db in the build process and then have a service setting that disables automatic gravity updates or a configurable stalesness window for updates.

-------- Original Message --------
On Wednesday, 03/18/26 at 16:16 azban ***@***.***> wrote:

> Yep, I also went down that route to try to get a test for this but ran into the network sandbox issue. My thought was then to try to package the macvendor database with pihole-ftl because it seems that it only gets updated with releases of pihole-ftl, and allow for a package override to specify another url. I got that working, but then realized that `pihole -g` also downloads lists and pihole suggests that is done weekly, so it didn't seem like something that made sense to package. I'm down to talk through solutions with you because you probably know more than me about how you want pihole to operate, but I assumed it may be something that isn't worth testing. I haven't seen a lot of mocked servers that enable testing like this in nixos tests.
>
> -------- Original Message --------
> On Wednesday, 03/18/26 at 15:03 Avery Vigolo ***@***.***> wrote:
>
>> averyvigolo left a comment [(NixOS/nixpkgs#501100)](https://github.com/NixOS/nixpkgs/pull/501100#issuecomment-4085561166)
>>
>> I thought I'd written a test for the list adding functionality, but unfortunately it sits uncommitted in my local repository. I think because I haven't yet figured out how to make it work in the network sandbox.
>>
>> Thanks for picking this up, I'll review the upgrades, but I can't get them merged myself.
>>
>> —
>> Reply to this email directly, [view it on GitHub](https://github.com/NixOS/nixpkgs/pull/501100#issuecomment-4085561166), or [unsubscribe](https://github.com/notifications/unsubscribe-auth/AAFORMZCH6L2JYIKBMF67HL4RMFJDAVCNFSM6AAAAACWW5PTN6VHI2DSMVQWIX3LMV43OSLTON2WKQ3PNVWWK3TUHM2DAOBVGU3DCMJWGY).
>> You are receiving this because you authored the thread.Message ID: ***@***.***>
