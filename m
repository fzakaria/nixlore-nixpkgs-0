From: "MakiseKurisu" <MakiseKurisu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/apparmor: fix lsm loading order
Date: Tue, 21 Jul 2026 16:19:38 +0000
Message-ID: <533428.rc3623824460@nixpkgs.nixlore.dev>
In-Reply-To: <533428.rc3447949595@nixpkgs.nixlore.dev>
References: <533428@nixpkgs.nixlore.dev> <533428.rc3447949595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533428#discussion_r3623824460
X-GitHub-Login: MakiseKurisu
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

For what is worth most of the content in this profile is based on existing unconfined profiles in `apparmor-profiles`, which include this rule to reference `/etc/apparmor.d/local/<program>` for local override. That's where you find this `local/README`.
