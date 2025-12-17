From: "cdrage" <cdrage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] podman-desktop: set system defaults dir to /etc/podman-desktop
Date: Wed, 17 Dec 2025 19:48:34 +0000
Message-ID: <466963.r3589388618@nixpkgs.nixlore.dev>
In-Reply-To: <466963@nixpkgs.nixlore.dev>
References: <466963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466963#pullrequestreview-3589388618
X-GitHub-Login: cdrage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks for the continued support for Podman Desktop on NixOS! :) I am part of the dev team that implemented this feature.

I've commented on here regarding the discussion upstream-wise: https://github.com/podman-desktop/podman-desktop/discussions/15377#discussioncomment-15282702 also keep in mind that we've changed locations of the const file in `1.24.2` of Podman Desktop! 

`/etc/podman-desktop` isn't used by Podman Desktop at all, so it wouldn't conflict with any existing directories. So this patch LGTM. 

It's a reasonable change since `/usr/` doesn't exist on nixos! I see other nix packages are doing the same: https://github.com/search?q=repo%3ANixOS%2Fnixpkgs+%22%2Fusr%2Fshare%22&type=code&p=1

And since it's a read-only admin-specified config file.. it makes sense that specifically only on nixos it should live in `/etc/podman-desktop`. 

This looks good to me!

Reviewed-by: cdrage <cdrage@users.noreply.github.com>
