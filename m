From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/apparmor: fix lsm loading order
Date: Sun, 21 Jun 2026 05:24:48 +0000
Message-ID: <533428.rc3447949595@nixpkgs.nixlore.dev>
In-Reply-To: <533428.patch.fe3a14252133@nixpkgs.nixlore.dev>
References: <533428@nixpkgs.nixlore.dev> <533428.patch.fe3a14252133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533428#discussion_r3447949595
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/incus.nix b/nixos/modules/virtualisation/incus.nix
> @@ -363,21 +362,27 @@ in
> [...]
> 
> -          profile incusd ${lib.getExe' config.virtualisation.incus.package "incusd"} flags=(unconfined) {
> -            userns,
> -
> -            include "/var/lib/incus/security/apparmor/cache"
> -
> -            # Site-specific additions and overrides. See local/README for details.
> -            include if exists <local/incusd>

CC @MakiseKurisu : will users be upset if this `local/incusd` include goes away? this code was added in https://github.com/NixOS/nixpkgs/pull/386060, unfortunately i'm not sure how to follow the "See local/README" reference to find those details.
