From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/docker-image: conflicting with container runtime's resolv.conf
Date: Sat, 13 Jun 2026 12:21:36 +0000
Message-ID: <528965.rc3407945317@nixpkgs.nixlore.dev>
In-Reply-To: <528965.patch.841a4d846bf3@nixpkgs.nixlore.dev>
References: <528965@nixpkgs.nixlore.dev> <528965.patch.841a4d846bf3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528965#discussion_r3407945317
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/docker-image.nix b/nixos/modules/virtualisation/docker-image.nix

Should they be `lib.mkForce`'d to prevent build failures?

Also, the commit message could include what docker does to `/etc/resolv.conf` that cannot be done thru `networking.resolvconf.extraOptions`. At least I assume it can't since I think disabling the resolvconf machinery (and the ability to declaratively configure it) is a bit of unnecessary cost if all I want is some containers. For instance the `nixos/podman` module doesn't do that either I think.
