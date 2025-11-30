From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/userborn: introduce config.services.userborn.static mode
Date: Sun, 30 Nov 2025 20:50:00 +0000
Message-ID: <465906.c3593352974@nixpkgs.nixlore.dev>
In-Reply-To: <465906@nixpkgs.nixlore.dev>
References: <465906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465906#issuecomment-3593352974
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Yes, by "embedded appliance-style applications" I mean systems that don't use NixOS generations **at all**. We're currently doing this for application VMs that are built with raw `nix build` and are _entirely_ stateless.
> > What would be a good assertion for "generations / typical nixos management aren't used"?
> 
> Assert that `nixos-rebuild{,-ng}` shouldn't be installed.

You could do that via `system.switch.enable`. 

EDIT: Please note, however, that this doesn't solve all cases. When you build an image based system and update it with `systemd-sysupdate` for example, you should still not use the static mode. However, I think, this assert would be good enough to prohibit most frivolous use.
