From: "sjcobb2022" <sjcobb2022@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/apparmor: fix lsm loading order
Date: Thu, 25 Jun 2026 02:46:54 +0000
Message-ID: <533428.rc3471553399@nixpkgs.nixlore.dev>
In-Reply-To: <533428.rc3447949595@nixpkgs.nixlore.dev>
References: <533428@nixpkgs.nixlore.dev> <533428.rc3447949595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533428#discussion_r3471553399
X-GitHub-Login: sjcobb2022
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

We could add these unconditionally to the apparmor global rules when incus is on? As in just put those in outside the now-removed profile.
