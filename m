From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/services/service: add flags, flagFormat
Date: Fri, 24 Jul 2026 23:09:08 +0000
Message-ID: <509595.c5075390710@nixpkgs.nixlore.dev>
In-Reply-To: <509595@nixpkgs.nixlore.dev>
References: <509595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509595#issuecomment-5075390710
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @ElvishJerricco posted a [comment on Discourse](https://discourse.nixos.org/t/init-system-freedom-on-nixos/78333/98) relevant to this topic:
>
> > the CLI flags of a program are _often_ the same between service managers, but somewhat likely to differ based on the execution context, e.g. whether it needs to daemonize, signal rediness via some protocol, create a PID file, etc..

But again that is system specific setting that could easily be added as:
```nix
systemd.mainStartProgram = programs.argc + "--systemd-specific-flag <test>"
```
