From: "magneticflux-" <magneticflux-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/murmur: Gracefully reload the ACME certificates
Date: Mon, 15 Jun 2026 03:07:38 +0000
Message-ID: <529919.rc3410817509@nixpkgs.nixlore.dev>
In-Reply-To: <529919.rc3410719383@nixpkgs.nixlore.dev>
References: <529919@nixpkgs.nixlore.dev> <529919.rc3410719383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529919#discussion_r3410817509
X-GitHub-Login: magneticflux-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/murmur.nix b/nixos/modules/services/networking/murmur.nix
> @@ -360,6 +361,10 @@ in
>            -o /run/murmur/murmurd.ini \
>            -i ${configFile}
>        '';
> +      reload = ''

That option is from NixOS (`systemd.services.<name>.reload`): https://github.com/NixOS/nixpkgs/blob/0735437c1bcefaa365c21a2d148005edd29fb63f/nixos/lib/systemd-unit-options.nix#L453-L460

(added in https://github.com/NixOS/nixpkgs/commit/4d193b7262b7302e29322c41de70eb700323ed96)
