From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking]: Deprecate the NixOS activation script
Date: Sun, 18 Jan 2026 14:14:59 +0000
Message-ID: <475305.c3765340677@nixpkgs.nixlore.dev>
In-Reply-To: <475305@nixpkgs.nixlore.dev>
References: <475305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/475305#issuecomment-3765340677
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm concerned that this is going to pad an already large list of services with a bunch of new oneshot services ([e.g.](https://github.com/NixOS/nixpkgs/pull/475366/files)). Is it feasible to push these scripts into the ExecStartPre slot of the existing services?

I wrote down [strategies to get rid of activation scripts](https://github.com/nikstur/userborn?tab=readme-ov-file#replacing-systemactivationscripts) (see my comment above) and my recommendation indeed is to try in that order: tmpfiles -> ExecStartPre -> standalone service.   

But I also share @r-vdp sentiment: systemd services aren't problematic by themselves. IMO there is no difference between running a script and running a script in a systemd service. The latter has the benefit of parallelism.
