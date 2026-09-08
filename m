From: "Peronia" <Peronia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor sprint
Date: Tue, 08 Sep 2026 07:21:50 +0000
Message-ID: <535319.c5580974215@nixpkgs.nixlore.dev>
In-Reply-To: <535319@nixpkgs.nixlore.dev>
References: <535319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535319#issuecomment-5580974215
X-GitHub-Login: Peronia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested it and got this (old data are in place):
`Sep 08 09:04:13 host crowdsec[234185]: time="2026-09-08T09:04:13+02:00" level=fatal msg="while setting up trace directory: mkdir /var/lib/crowdsec: file exists"`
So I renamed `/var/lib/private/crowdsec` and restart the service:
```log
Sep 08 09:08:33 host (crowdsec)[234896]: crowdsec.service: Failed to set up mount namespacing: /var/lib/private/crowdsec/data: No such file or directory
Sep 08 09:08:33 host (crowdsec)[234896]: crowdsec.service: Failed at step NAMESPACE spawning /nix/store/jiy3s0jf438kb0mvp3plpr0fag69jrfn-crowdsec-1.7.8/bin/crowdsec: No such file or directory
```
So I don't know what to do.

Also I noticed that the service will try always to restart. I was at restart counter 1820. In my opinoin that has no effect.
