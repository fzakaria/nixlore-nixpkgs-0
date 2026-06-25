From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-26.05] nixos/apparmor: fix lsm loading order
Date: Thu, 25 Jun 2026 22:04:22 +0000
Message-ID: <535329.c4804552431@nixpkgs.nixlore.dev>
In-Reply-To: <535329@nixpkgs.nixlore.dev>
References: <535329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535329#issuecomment-4804552431
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> but I'd generally not want to change behavior on the stable release unless it's actively fixing users or is new capability.

The thing being changed is the apparmor profile of incus. The underlying problem is in LSM loading order if apparmor is loaded after bpf while audit is also enabled, breaking audit somehow (for all users of apparmor+audit, not just incus users).

The problem is, the incus apparmor profile was broken to some degree, and only ever *appeared* to be working. We have a choice to make between removing the (arguably broken) incus apparmor profile (*technically* changing behavior of incus in the process), or running with a broken LSM interaction for half a year. Neither is great.
