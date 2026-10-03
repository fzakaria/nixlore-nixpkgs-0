From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] systemd: 261.3 -> 262
Date: Sat, 03 Oct 2026 17:28:55 +0000
Message-ID: <559244.c5971661037@nixpkgs.nixlore.dev>
In-Reply-To: <559244@nixpkgs.nixlore.dev>
References: <559244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559244#issuecomment-5971661037
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I switched my laptop to this branch. Two observations:
1. @Skyb0rg007 is right and we should add 
```nix
boot.initrd.systemd.additionalUpstreamUnits = [ "systemd-udevd-varlink.socket" ];
```
2. `systemd-pcrlogin@` fails for every user with lanzaboote. I think this is due to https://github.com/systemd/systemd/pull/42796 which now requires a signed PCR policy which we don't have (or at least I don't). I think we might want to report this upstream and suggest that this cause only a warning and not a failure. For now on our side we could do something like
```nix
services."systemd-pcrlogin@".unitConfig.ConditionPathExists = "/run/systemd/nvpcr/login.auth";
```

I'm not very knowledgeable with all this PCR stuff, so feel free to suggest a better fix if you can think of one.
