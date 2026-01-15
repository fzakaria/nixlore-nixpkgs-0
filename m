From: "twoolie" <twoolie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking]: Deprecate the NixOS activation script
Date: Thu, 15 Jan 2026 06:02:14 +0000
Message-ID: <475305.c3753030217@nixpkgs.nixlore.dev>
In-Reply-To: <475305@nixpkgs.nixlore.dev>
References: <475305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/475305#issuecomment-3753030217
X-GitHub-Login: twoolie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>Additionally, we recently introduced nixos-init to allow for an interpreter-less nixos boot sequence, which already doesn't run any activation scripts. 

Looking at some of the related PRs, many of the former activation scripts are becoming scripts run by systemd. I don't think we can claim this is "interpreter-less" unless we're strictly talking about removal of the activation script itself.

I'm concerned that this is going to pad an already large list of services with a bunch of new oneshot services ([e.g.](https://github.com/NixOS/nixpkgs/pull/475366/files)). Is it feasible to push these scripts into the `ExecStartPre` slot of the existing services?
