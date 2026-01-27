From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/wpa_supplicant: Broken EAP-TLS though wpa_supplicant
Date: Tue, 27 Jan 2026 09:18:58 +0000
Message-ID: <480355.c3804045814@nixpkgs.nixlore.dev>
In-Reply-To: <480355@nixpkgs.nixlore.dev>
References: <480355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/480355#issuecomment-3804045814
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ideally this would have been feature-flagged and not enabled by default until non-trivial use-cases (more complex than connecting to simple PKS based home wifi) are confirmed to be working

You're right, the problem is that this PR has been pending since July 2025, I have asked for reviews and help with testing in [three](https://discourse.nixos.org/t/prs-ready-for-review/3032/5708?u=rnhmjoj) [separate](https://discourse.nixos.org/t/prs-ready-for-review/3032/5787?u=rnhmjoj) [occasions](https://discourse.nixos.org/t/prs-ready-for-review/3032/5950?u=rnhmjoj) in the NixOS forum, but nobody ever answered. To make things worse, NetworkManager has been orphaned for more than a year and nobody has answered the [call for maintainers](https://discourse.nixos.org/t/call-for-maintainers-networkmanager-and-connman/67681), despite the seemingly large user base.

I really did my best to test it as thoroughly as possible, but some setup are simply inaccessible to me. I know it's not fair, but sadly the only way to get some feedback for NixOS changes, as of lately, is to cause a breakage. 

> and if this isn't in a stable release yet this should probably still be done before the next stable release.

I postponed the change to after the 25.11 stable release to minimise the annoyances and hoping to fix every issue that would come out in time for 26.05. I would still try not to revert it, unless we find some usecase that is impossible to fix with the current hardening settings.

>  systemd.services.wpa_supplicant.serviceConfig.BindReadOnlyPaths = [
>    "/run/current-system/sw/lib"
>  ];

This should be safe to do by default, I'll make a PR to fix it.
Thank you.
